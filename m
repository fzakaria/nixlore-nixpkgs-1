From: "MikaelFangel" <MikaelFangel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] nwjs: 0.54.1 -> 0.82.0
Date: Mon, 06 Nov 2023 19:29:49 +0000
Message-ID: <262424.rc1383864680@nixpkgs.nixlore.dev>
In-Reply-To: <262424.rc1383852951@nixpkgs.nixlore.dev>
References: <262424@nixpkgs.nixlore.dev> <262424.rc1383852951@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/262424#discussion_r1383864680
X-GitHub-Login: MikaelFangel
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

Thanks for pointing it out. I'm just a bit confused because the runtime dependency was added by you (now lost because of the rebase) and all apps that depend on nwjs builds and run. So for the ease of testing next time which feature is currently broken that this fix? If any? (:
