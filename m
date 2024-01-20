From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cc-wrapper: relocate proprietary-compiler-specific material
Date: Sat, 20 Jan 2024 14:23:13 +0000
Message-ID: <282220.rc1460466784@nixpkgs.nixlore.dev>
In-Reply-To: <282220.patch.ee9a233b6877@nixpkgs.nixlore.dev>
References: <282220@nixpkgs.nixlore.dev> <282220.patch.ee9a233b6877@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/282220#discussion_r1460466784
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/cuda-modules/cuda/overrides.nix b/pkgs/development/cuda-modules/cuda/overrides.nix
> @@ -112,7 +112,7 @@ attrsets.filterAttrs (attr: _: (builtins.hasAttr attr prev)) {
>          useCcForLibs = true;
>          gccForLibs = ccForLibs-wrapper.cc;
>        };
> -      cxxStdlibDir = ccForLibs-wrapper.cxxStdlib.solib;
> +      cxxStdlibDir = ccForLibs-wrapper.cxxStdlib.solib or (throw "necessary to fix CI");

Could you please elaborate, which CI you're referring to? The PR had passed the Ofborg checks
