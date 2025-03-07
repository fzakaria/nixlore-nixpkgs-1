From: "hzeller" <hzeller@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pprof: 0-unstable-2024-09-25 -> 0-unstable-2025-03-02
Date: Fri, 07 Mar 2025 15:59:03 +0000
Message-ID: <387655.rc1985313801@nixpkgs.nixlore.dev>
In-Reply-To: <387655.rc1983808377@nixpkgs.nixlore.dev>
References: <387655@nixpkgs.nixlore.dev> <387655.rc1983808377@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/387655#discussion_r1985313801
X-GitHub-Login: hzeller
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pp/pprof/package.nix b/pkgs/by-name/pp/pprof/package.nix
> @@ -2,19 +2,26 @@
> [...]
> +    hash = "sha256-pvjKxBHIL1wq24Hsq3UOtYh+MEH4G1dOSz4lEyiTPRc=";
>    };
>  
> +  buildInputs = [
> +    libllvm
> +  ];
> +
> +  nativeCheckInputs = buildInputs;

To specific, this was the error without having `nativeCheckInputs` the `libllvm` available.

```
Running phase: checkPhase
ok      github.com/google/pprof/fuzz    0.002s
--- FAIL: TestObjFile (0.01s)
    --- FAIL: TestObjFile/fixed_load_address (0.00s)
        binutils_test.go:379: SourceLine for main: got [{main /tmp/hello.c 3 0 0}]; want [{main /tmp/hello.c 3 0 3}]
    --- FAIL: TestObjFile/simulated_ASLR_address (0.00s)
        binutils_test.go:379: SourceLine for main: got [{main /tmp/hello.c 3 0 0}]; want [{main /tmp/hello.c 3 0 3}]
FAIL
FAIL    github.com/google/pprof/internal/binutils       0.030s
FAIL
```

While with the `nativeCheckInputs` it succeeded.
 It is a go project, maybe the `buildGoModule` needs that ?

(Looking around, it seems that only one other project, a rust-based  ([teleport](https://github.com/NixOS/nixpkgs/blob/nixos-unstable/pkgs/servers/teleport/generic.nix#L68)) which does that (but it also has `doCheck = false` so something else might be going on there)).
