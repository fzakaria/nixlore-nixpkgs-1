From: "phijor" <phijor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskellPackages.Agda: Split outputs to reduce closure size
Date: Mon, 08 Apr 2024 17:30:09 +0000
Message-ID: <302351.rc1556183761@nixpkgs.nixlore.dev>
In-Reply-To: <302351.patch.294245f7501e@nixpkgs.nixlore.dev>
References: <302351@nixpkgs.nixlore.dev> <302351.patch.294245f7501e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/302351#discussion_r1556183761
X-GitHub-Login: phijor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/agda/default.nix b/pkgs/build-support/agda/default.nix
> @@ -40,13 +40,14 @@ let
>          allPackages = withPackages (filter self.lib.isUnbrokenAgdaPackage (attrValues self));
>        };
>      };
> -    inherit (Agda) meta;
> +    # Agda is a split package with multiple outputs; do not inherit them here.
> +    meta = removeAttrs Agda.meta [ "outputsToInstall" ];

The interaction of multiple-output packages and `outputsToInstall` was very surprising to me (Why does changing a _meta_ attribute cause an evaluation error?? I believe I ran into #255947). Is removing `outputsToInstall` for the derived package the right thing to do here?
