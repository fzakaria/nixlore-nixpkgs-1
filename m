From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] nwjs: 0.54.1 -> 0.82.0
Date: Mon, 06 Nov 2023 19:19:35 +0000
Message-ID: <262424.rc1383852951@nixpkgs.nixlore.dev>
In-Reply-To: <262424.patch.b4c8a38c0fc6@nixpkgs.nixlore.dev>
References: <262424@nixpkgs.nixlore.dev> <262424.patch.b4c8a38c0fc6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/262424#discussion_r1383852951
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/nwjs/default.nix b/pkgs/development/tools/nwjs/default.nix
> @@ -1,98 +1,134 @@
> [...]
> +      }."${flavor + bits}";
> +    };
>  
> -  # we have runtime deps like sqlite3 that should remain
> -  dontPatchELF = true;
> +  nativeBuildInputs = [ autoPatchelfHook ];
> +  buildInputs = [ nwEnv ];
> +  runtimeDependencies = [ nwEnv stdenv.cc.libc stdenv.cc.cc ];

```suggestion
  appendRunpaths = map (pkg: (lib.getLib pkg) + "/lib") [ nwEnv stdenv.cc.libc stdenv.cc.cc ];
```

[runtimeDependancies](https://github.com/NixOS/nixpkgs/blob/0d930cd6bbfeda4bef5be62eca5d7f83380c55a6/pkgs/build-support/setup-hooks/auto-patchelf.py#L218) only adds the rpath to the exe but [appendRunpaths](https://github.com/NixOS/nixpkgs/blob/0d930cd6bbfeda4bef5be62eca5d7f83380c55a6/pkgs/build-support/setup-hooks/auto-patchelf.py#L245) will add rpath to the exe and shared objects, which mirrors what the original code did.

this is kind of important for dlopen as dlopen searches the runpath in the shared object it is called from. however, i think the net effect of this change is nothing as the library we care about `libnw.so` contains references to libs in nwEnv making buildInputs sufficient.
