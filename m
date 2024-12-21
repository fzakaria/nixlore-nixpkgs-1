From: "IncredibleLaser" <IncredibleLaser@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] managarr: init at v0.4.2
Date: Sat, 21 Dec 2024 14:53:29 +0000
Message-ID: <367042.rc1894641928@nixpkgs.nixlore.dev>
In-Reply-To: <367042.patch.7567d65ca9df@nixpkgs.nixlore.dev>
References: <367042@nixpkgs.nixlore.dev> <367042.patch.7567d65ca9df@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/367042#discussion_r1894641928
X-GitHub-Login: IncredibleLaser
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ma/managarr/package.nix b/pkgs/by-name/ma/managarr/package.nix
> @@ -0,0 +1,35 @@
> [...]
> +in
> +
> +rustPlatform.buildRustPackage {
> +  inherit pname version;
> +  src = fetchFromGitHub {
> +    owner = "Dark-Alex-17";
> +    repo = "managarr";
> +    rev = "v${version}";

I'm a bit unsure still about using ref the way I do with the tag directly. It works, as this is how I built the package, but I just see that usually it's something like `/revs/tags/${version}` (nix-update doesn't seem to be able to use the tag attribute yet). If necessary, I can change this.
