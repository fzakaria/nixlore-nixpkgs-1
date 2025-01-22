From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] xephem: init at 4.2.0
Date: Wed, 22 Jan 2025 07:49:00 +0000
Message-ID: <294622.rc1924842357@nixpkgs.nixlore.dev>
In-Reply-To: <294622.patch.96ed2deb2eda@nixpkgs.nixlore.dev>
References: <294622@nixpkgs.nixlore.dev> <294622.patch.96ed2deb2eda@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/294622#discussion_r1924842357
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/xe/xephem/package.nix b/pkgs/by-name/xe/xephem/package.nix
> @@ -0,0 +1,83 @@
> [...]
> +  installShellFiles,
> +  motif,
> +  openssl,
> +  groff,
> +  xorg,
> +}:
> +
> +gcc13Stdenv.mkDerivation rec {

Please add a comment why we use GCC 13 here.

If it is just due to the new warnings-made-errors, I would suggest to set `env.NIX_CFLAGS_COMPILE = "-Wno-error=..."` instead.
