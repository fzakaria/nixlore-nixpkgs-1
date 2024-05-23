From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] Add gnat14Packages
Date: Thu, 23 May 2024 08:53:30 +0000
Message-ID: <313763.rc1611286186@nixpkgs.nixlore.dev>
In-Reply-To: <313763.patch.7b1aed33b7af@nixpkgs.nixlore.dev>
References: <313763@nixpkgs.nixlore.dev> <313763.patch.7b1aed33b7af@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/313763#discussion_r1611286186
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/ada-modules/gnatprove/default.nix b/pkgs/development/ada-modules/gnatprove/default.nix
> @@ -7,10 +7,21 @@
> [...]
>    gnat_version = lib.versions.major gnat.version;
>  
> +  # gnatprove fsf-14 requires gpr2 from a special branch
> +  gpr2_24_2_next = gpr2.overrideAttrs(old: {
> +    src = fetchFromGitHub {
> +      owner = "AdaCore";
> +      repo = "gpr";
> +      rev = "24.2-next";

Please use the `v24.2.0-next` tag name or a revision instead of the branch, since the latter can't be reproduced properly.
