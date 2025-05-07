From: "yzx9" <yzx9@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gysmo: init at 0.2.0
Date: Wed, 07 May 2025 14:21:05 +0000
Message-ID: <404903.rc2077750463@nixpkgs.nixlore.dev>
In-Reply-To: <404903.patch.040fc645af37@nixpkgs.nixlore.dev>
References: <404903@nixpkgs.nixlore.dev> <404903.patch.040fc645af37@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/404903#discussion_r2077750463
X-GitHub-Login: yzx9
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gy/gysmo/package.nix b/pkgs/by-name/gy/gysmo/package.nix
> @@ -0,0 +1,36 @@
> [...]
> +stdenv.mkDerivation rec {
> +  pname = "gysmo";
> +  version = "0.2.0";
> +
> +  src = fetchFromGitHub {
> +    owner = "grosheth";
> +    repo = "gysmo";
> +    rev = "v${version}";

`rev` -> `tag`, `sha256` -> `hash`. BTW, you can set `hash = "";` and run `nix build .#gysmo` to get a hash string.
