From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] nwjs: 0.54.1 -> 0.82.0
Date: Sun, 22 Oct 2023 03:03:25 +0000
Message-ID: <262424.rc1367827017@nixpkgs.nixlore.dev>
In-Reply-To: <262424.patch.b4c8a38c0fc6@nixpkgs.nixlore.dev>
References: <262424@nixpkgs.nixlore.dev> <262424.patch.b4c8a38c0fc6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/262424#discussion_r1367827017
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/nwjs/default.nix b/pkgs/development/tools/nwjs/default.nix
> @@ -1,60 +1,113 @@
> [...]
> +        "x64" = "sha256-mUeTD2lVhouHYZzFAwrT/sTfPdwzhpgBuGUQdvKjUCQ=";
> +      }."${flavor + bits}";
> +    };
>  
> -  # we have runtime deps like sqlite3 that should remain
> -  dontPatchELF = true;
> +  nativeBuildInputs = [ makeWrapper autoPatchelfHook ];
> +  runtimeDependencies = [ sqlite libuuid udev ];

```suggestion
  buildInputs = [ nwEnv ];
  runtimeDependencies = [ nwEnv stdenv.cc.libc stdenv.cc.cc ];
```

that gives me a relatively decent runpath in the nw binary and the dlopen can find sqlite and stuff as that is in the nwEnv. the libs end up with minimal runpaths that match their dependencies.

the binary still works without the `runtimeDependencies` as the path to nwEnv will end up coming from the shared library `nwjs/lib/libnw.so` and the libc and gcc-lib paths will come from shared objects from somewhere. but leaving `runtimeDependancies` in gives an rpath in the binary that is similar to programs build with nix.
