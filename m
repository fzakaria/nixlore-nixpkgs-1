From: "LunNova" <LunNova@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] rocmPackages: 6.0.2 -> 6.3.3, and various ROCm build fixes and new packages
Date: Thu, 26 Dec 2024 01:25:04 +0000
Message-ID: <367695.rc1897534084@nixpkgs.nixlore.dev>
In-Reply-To: <367695.rc1897522435@nixpkgs.nixlore.dev>
References: <367695@nixpkgs.nixlore.dev> <367695.rc1897522435@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/367695#discussion_r1897534084
X-GitHub-Login: LunNova
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/rocm-modules/6/rocm-device-libs/default.nix b/pkgs/development/rocm-modules/6/rocm-device-libs/default.nix
> @@ -19,39 +22,44 @@ let
> [...]
>  
> -  passthru.updateScript = rocmUpdateScript {
> -    name = finalAttrs.pname;
> -    owner = finalAttrs.src.owner;
> -    repo = finalAttrs.src.repo;
> -  };
> +  dontStrip = true;
> +  env.CFLAGS = "-g1 -gz";

Will yeet them soontm, there's an entry in the todos.  
I added line table only debug flags to a lot of the derivations while profiling some perf issues while this was out of tree.
