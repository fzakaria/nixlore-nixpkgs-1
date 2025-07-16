From: "limwa" <limwa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: jdk8
Date: Wed, 16 Jul 2025 11:54:33 +0000
Message-ID: <425323.c3078240957@nixpkgs.nixlore.dev>
In-Reply-To: <425323@nixpkgs.nixlore.dev>
References: <425323@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/425323#issuecomment-3078240957
X-GitHub-Login: limwa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## My root cause analysis

(TL;DR below)

### Steps

1. First, I tried to build `jdk8` with `separateDebugInfo = false` to ensure that the problem is not due to the recent changes to `separateDebugInfo`. The build failed, which indicates the problem is with `__structuredAttrs = true`.

2. I had found previously that the binaries in the `jre` output differ with `__structuredAttrs = false` and `__structuredAttrs = true` (determined with the help of `nix develop .#jdk8`). Therefore, to understand why they differed, I decided to add the following to the `jdk8` derivation.
    ```nix
    postUnpack = ''
      set -x
    '';
    ```

    With this applied, I ran `nix build .#jdk8 -L` with `__structuredAttrs = false` and `__structuredAttrs = true`. I stored the logs in two separate files and compared them with `delta`. I also replaced the output directories on both logs with the same text so that `delta` wouldn't flag these as differences.

3. The diffs showed many differences, with one in particular standing out.

    ```diff
    diff --git a/log b/log
    index 29ef7af2efe5..8b613ab929cb 100644
    --- a/log
    +++ b/log
    @@ -858,9 +858,9 @@ openjdk> +++ _eval _multioutConfig
     openjdk> +++ declare -F _multioutConfig
     openjdk> +++ _multioutConfig
     openjdk> ++++ getAllOutputNames
    -openjdk> ++++ '[' -n '' ']'
    -openjdk> ++++ echo 'out jre'
    -openjdk> +++ '[' 'out jre' = out ']'
    +openjdk> ++++ '[' -n 1 ']'
    +openjdk> ++++ echo 'jre out'
    +openjdk> +++ '[' 'jre out' = out ']'
     openjdk> +++ '[' -z 1 ']'
     openjdk> +++ '[' -z '' ']'
     openjdk> +++ local confScript=
    ```
    
    With `__structuredAttrs = false`, `getAllOutputNames` returns `out jre`, but with `__structuredAttrs = true`, it returns `jre out`. This is unexpected, but normally it wouldn't be something to worry about.

	Other than this, the diffs also revealed some differences in the fixup phase, in particular, when running the `postFixup` hook, which I'll explain next.

#### The `postFixup` hook

[Code](https://github.com/NixOS/nixpkgs/blob/9771deb49b9b8b0b83615d11c070b071b18db2ab/pkgs/development/compilers/openjdk/generic.nix#L633-L652)

In this hook, the intent is to remove dependencies on the bootstrap JDK and use the libraries built in the build phase instead.

So, with `__structuredAttrs = false`, the `LIBDIRS` variable is initialized first with the libraries from the `jre` output and then with the ones from the `out` output (paths are added in reverse order`), whereas with `__structuredAttrs = true`, the `LIBDIRS` variable is initialized first with the libraries from the `out` output and then with the ones from the `jre` output.

```diff
-openjdk> +++++ LIBDIRS=$jre/lib/openjdk/jre/lib/amd64:$jre/lib/openjdk/jre/lib/amd64/jli:$jre/lib/openjdk/jre/lib/amd64/server::$out/lib/openjdk/jre/lib/amd64:$out/lib/openjdk/jre/lib/amd64/jli:$out/lib/openjdk/jre/lib/amd64/server:$out/lib/openjdk/lib/amd64:$out/lib/openjdk/lib/amd64/jli::
+openjdk> +++++ LIBDIRS=$out/lib/openjdk/jre/lib/amd64:$out/lib/openjdk/jre/lib/amd64/jli:$out/lib/openjdk/jre/lib/amd64/server:$out/lib/openjdk/lib/amd64:$out/lib/openjdk/lib/amd64/jli::$jre/lib/openjdk/jre/lib/amd64:$jre/lib/openjdk/jre/lib/amd64/jli:$jre/lib/openjdk/jre/lib/amd64/server::
```

After this step, all outputs are patched. In this step, for every executable and library, the `LIBDIRS` is prepended to its RPATH. After that, the RPATH is shrunk (see README in https://github.com/NixOS/patchelf for more details) and all redundant paths (paths that do not provide any needed libraries or that provide a library that was already provided) are removed.

With `__structuredAttrs = false`, the binaries in the `out` output are patched with libraries provided by the `jre` and `out` outputs, respectively, and then the binaries in the `jre` output are patched with libraries provided by the `jre` output.

With `__structuredAttrs = true`, the binaries in the `jre` output are patched with libraries provided by the `out` output (the `out` output contains all libraries from the `jre` output) and then the binaries in the `out` output are patched with libraries provided by the `out` output.

In both situations, there are no cycles, but the problem is that the `out` output also contains a symlink to the `jre` output, which completes the cycle when `__structuredAttrs = true`.

### Testing

To prove my hypothesis, I added the following to the `postUnpack` hook:

```bash
getAllOutputNames() {
  echo out jre
}
```

The build was successful.

### Conclusion (TL;DR)

In summary, the problem is caused because the `getAllOutputNames` function returns different results depending on the value of `__structuredAttrs`, and the `LIBDIRS` variable needs to be constructed in a given order. The libraries provided by the `jre` output always need to come first, to avoid a cycle.
