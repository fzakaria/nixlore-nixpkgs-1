From: "TomaSajt" <TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] when: init at 1.1.45
Date: Mon, 20 Nov 2023 19:08:08 +0000
Message-ID: <268055.rc1399627834@nixpkgs.nixlore.dev>
In-Reply-To: <268055@nixpkgs.nixlore.dev>
References: <268055@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/268055#discussion_r1399627834
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/when/default.nix b/pkgs/applications/misc/when/default.nix
> @@ -0,0 +1,42 @@
> +{ lib
> +, stdenv
> +, perl
> +, installShellFiles
> +, fetchFromBitbucket
> +}:
> +
> +stdenv.mkDerivation {

You could change `stdenv` to `stdenvNoCC` if you want to, 'cause this derivation is really just patching a perl script, no `gcc` is used
