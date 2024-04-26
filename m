From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] buildComposerProject/Repository: drop empty phases
Date: Fri, 26 Apr 2024 20:17:07 +0000
Message-ID: <306226.rc1581492048@nixpkgs.nixlore.dev>
In-Reply-To: <306226.patch.2bd1945e4c34@nixpkgs.nixlore.dev>
References: <306226@nixpkgs.nixlore.dev> <306226.patch.2bd1945e4c34@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/306226#discussion_r1581492048
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/php/build-composer-project.nix b/pkgs/build-support/php/build-composer-project.nix
> @@ -29,38 +29,9 @@ let
>        patches = previousAttrs.patches or [ ];
>        strictDeps = previousAttrs.strictDeps or true;
>  
> -      # Should we keep these empty phases?

IIRC, the point is to prevent running `./configure`, `make` & co., while still being able to `overrideAttrs` like in `mkDerivation`-based packages (e.g. without having to also override `dontConfigure` back to `false`). It should probably be documented.
