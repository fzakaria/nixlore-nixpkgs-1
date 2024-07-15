From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] birdtray: fix PATH handling, move to by-name
Date: Mon, 15 Jul 2024 13:30:39 +0000
Message-ID: <327363.rc1677836889@nixpkgs.nixlore.dev>
In-Reply-To: <327363.patch.f11390ea2510@nixpkgs.nixlore.dev>
References: <327363@nixpkgs.nixlore.dev> <327363.patch.f11390ea2510@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/327363#discussion_r1677836889
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/bi/birdtray/package.nix b/pkgs/by-name/bi/birdtray/package.nix
> @@ -0,0 +1,61 @@
> [...]
> +
> +stdenv.mkDerivation rec {
> +  pname = "birdtray";
> +  version = "1.11.4";
> +
> +  src = fetchFromGitHub {
> +    owner = "gyunaev";
> +    repo = pname;

Please don't use this.

`repo = pname;` is nice for DRY but creates a binding that goes too far.

See further information about this here: https://github.com/nix-community/nixpkgs-lint/issues/21
