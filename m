From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] buildComposerProject/Repository: drop empty phases
Date: Thu, 02 May 2024 08:20:46 +0000
Message-ID: <306226.rc1587248602@nixpkgs.nixlore.dev>
In-Reply-To: <306226.rc1581492048@nixpkgs.nixlore.dev>
References: <306226@nixpkgs.nixlore.dev> <306226.rc1581492048@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/306226#discussion_r1587248602
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/php/build-composer-project.nix b/pkgs/build-support/php/build-composer-project.nix
> @@ -29,38 +29,9 @@ let
>        patches = previousAttrs.patches or [ ];
>        strictDeps = previousAttrs.strictDeps or true;
>  
> -      # Should we keep these empty phases?

Do the packages even contain files which would be run? It is probably surprising if they are not run here and it masks the default mkDerivation behavior.
