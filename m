From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/17] qt5: fix cross
Date: Tue, 07 Nov 2023 15:40:04 +0000
Message-ID: <264965.rc1385126441@nixpkgs.nixlore.dev>
In-Reply-To: <264965.patch.930a63167bf4@nixpkgs.nixlore.dev>
References: <264965@nixpkgs.nixlore.dev> <264965.patch.930a63167bf4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/264965#discussion_r1385126441
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/qt-5/5.15/default.nix b/pkgs/development/libraries/qt-5/5.15/default.nix
> @@ -338,6 +340,12 @@ let
> [...]
> -    qttranslations = bootstrapScope.qttranslations;
> +    # qttranslations causes eval-time infinite recursion when
> +    # cross-compiling; disabled for now.
> +    qttranslations =
> +      if stdenv.buildPlatform == stdenv.hostPlatform
> +      then bootstrapScope.qttranslations
> +      else null;
> +    qutebrowser = final.callPackage ../../../../applications/networking/browsers/qutebrowser { };

Applications don't belong here so I suggest #251671.
