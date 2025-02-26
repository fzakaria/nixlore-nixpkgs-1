From: "jbedo" <jbedo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] rPackages.prqlr: fixed build
Date: Wed, 26 Feb 2025 23:04:22 +0000
Message-ID: <385277.rc1972549162@nixpkgs.nixlore.dev>
In-Reply-To: <385277.r2646151897@nixpkgs.nixlore.dev>
References: <385277@nixpkgs.nixlore.dev> <385277.r2646151897@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/385277#discussion_r1972549162
X-GitHub-Login: jbedo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/r-modules/default.nix b/pkgs/development/r-modules/default.nix
> @@ -1227,6 +1227,11 @@ let
>        patchPhase = "patchShebangs configure";
>      });
>  
> +   prqlr = old.prqlr.overrideAttrs (attrs: {
> +      nativeBuildInputs = with pkgs; [ cargo rustc ] ++ attrs.nativeBuildInputs;

Can you move this to `packagesWithNativeBuildInputs`?
