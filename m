From: "SFrijters" <SFrijters@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] bcachefs-tools: install fish,bash,zsh shell completions, added version test
Date: Wed, 17 Jul 2024 21:18:53 +0000
Message-ID: <327994.rc1681770974@nixpkgs.nixlore.dev>
In-Reply-To: <327994.patch.989666769f56@nixpkgs.nixlore.dev>
References: <327994@nixpkgs.nixlore.dev> <327994.patch.989666769f56@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/327994#discussion_r1681770974
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/bc/bcachefs-tools/package.nix b/pkgs/by-name/bc/bcachefs-tools/package.nix
> @@ -97,6 +99,11 @@ stdenv.mkDerivation (finalAttrs: {
>    postInstall = ''
>      substituteInPlace $out/libexec/bcachefsck_all \
>        --replace-fail "/usr/bin/python3" "${python3}/bin/python3"
> +

Could you guard the new lines with `lib.optionalString (stdenv.buildPlatform.canExecute stdenv.hostPlatform)`? This will prevent build errors in cross compilation.
