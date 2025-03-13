From: "rvl" <rvl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] saxon: add query and transform binaries; clean-up
Date: Thu, 13 Mar 2025 01:45:51 +0000
Message-ID: <386860.rc1992524591@nixpkgs.nixlore.dev>
In-Reply-To: <386860.rc1992394901@nixpkgs.nixlore.dev>
References: <386860@nixpkgs.nixlore.dev> <386860.rc1992394901@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/386860#discussion_r1992524591
X-GitHub-Login: rvl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/java/saxon/default.nix b/pkgs/development/libraries/java/saxon/default.nix
> @@ -36,21 +37,33 @@ let
> [...]
> +        ];
> +        dontUnpack = true;
> +
> +        installPhase =
> +          ''
> +            unzip $src -d $out
> +            mkdir -p $out/bin $out/share $out/share/java
> +            cp -s "$out"/*.jar "$out/share/java/"  # */

That was mine, sorry. Emacs font-lock-mode used to mess up with `/*` inside a multi-line string. :blush:
