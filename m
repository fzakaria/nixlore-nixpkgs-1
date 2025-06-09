From: "starius" <starius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] sideswap: init at 1.8.0
Date: Mon, 09 Jun 2025 19:01:32 +0000
Message-ID: <415100.rc2136298036@nixpkgs.nixlore.dev>
In-Reply-To: <415100.rc2134901817@nixpkgs.nixlore.dev>
References: <415100@nixpkgs.nixlore.dev> <415100.rc2134901817@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/415100#discussion_r2136298036
X-GitHub-Login: starius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/li/libsideswap-client/default.nix b/pkgs/by-name/li/libsideswap-client/default.nix
> @@ -0,0 +1,56 @@
> [...]
> +    url = "https://github.com/sideswap-io/sideswap_rust.git";
> +    rev = "0ba7485f77c86d1a6ae64a0cfedba22afe4ed98a";
> +    sha256 = "sha256-ARtvXY/bbZ9jdOmwRp7KykokJLKReAGzFzyCXaSYNwA=";
> +
> +    # We need to have .git, otherwise sideswap_client fails to build:
> +    # could not find repository at '/build/source/sideswap_client'.
> +    deepClone = false;
> +    leaveDotGit = true;

I fixed this by patching the source in-place:

```
  # sideswap_client uses vergen to detect Git commit hash at build time. It
  # tries to access .git directory which is not present in Nix build dir.
  # Here we patch that place to use a hardcoded commit hash instead.
  postPatch = ''
    substituteInPlace sideswap_client/src/ffi.rs \
      --replace 'env!("VERGEN_GIT_SHA");' '"${finalAttrs.src.rev}";'

    substituteInPlace sideswap_client/build.rs \
      --replace 'vergen::vergen(vergen::Config::default()).unwrap();' ' '
  '';
```

They use vergen 5, which doesn't support overriding these things though env vars. [Only vergen 8+ supports this](https://github.com/rustyhorde/vergen/pull/146).

So I just replaced the only place in the source code where the commit is needed with a hardcoded constant (generaged by nix from the current commit). And disabled a call to vergen::vergen() function which attempts to access .git directory.

What do you think about this approach?
