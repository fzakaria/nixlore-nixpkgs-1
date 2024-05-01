From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] dragmap: init at 1.3.0
Date: Wed, 01 May 2024 20:48:09 +0000
Message-ID: <307720.rc1586809050@nixpkgs.nixlore.dev>
In-Reply-To: <307720.patch.c5998616d5b5@nixpkgs.nixlore.dev>
References: <307720@nixpkgs.nixlore.dev> <307720.patch.c5998616d5b5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/307720#discussion_r1586809050
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/dr/dragmap/package.nix b/pkgs/by-name/dr/dragmap/package.nix
> @@ -0,0 +1,59 @@
> [...]
> +
> +stdenv.mkDerivation rec {
> +  pname = "DRAGMAP";
> +  version = "1.3.0";
> +
> +  src = fetchFromGitHub {
> +    owner = "Illumina";
> +    repo = pname;

Please don't use this.

`repo = pname;` is nice for DRY but creates a binding that goes too far.

See further information about this here: https://github.com/nix-community/nixpkgs-lint/issues/21
