From: "b-rodrigues" <b-rodrigues@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rPackages.gmailr: fix build
Date: Mon, 26 Feb 2024 17:23:17 +0000
Message-ID: <291430.rc1503024800@nixpkgs.nixlore.dev>
In-Reply-To: <291430.rc1501900028@nixpkgs.nixlore.dev>
References: <291430@nixpkgs.nixlore.dev> <291430.rc1501900028@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/291430#discussion_r1503024800
X-GitHub-Login: b-rodrigues
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/r-modules/default.nix b/pkgs/development/r-modules/default.nix
> @@ -1000,6 +1000,10 @@ let
>        preConfigure = "patchShebangs configure";
>      });
>  
> +    gmailr = old.gmailr.overrideAttrs (attrs: {
> +      preConfigure = "patchShebangs configure";

thanks for explaining, but is there a benefit to doing this in the postpatch phase instead of the preconfigure phase ?
