From: "Adda0" <Adda0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nanobench: init at 4.3.11
Date: Thu, 16 Jan 2025 17:44:54 +0000
Message-ID: <374269.rc1918958689@nixpkgs.nixlore.dev>
In-Reply-To: <374269.patch.e356d3187c68@nixpkgs.nixlore.dev>
References: <374269@nixpkgs.nixlore.dev> <374269.patch.e356d3187c68@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/374269#discussion_r1918958689
X-GitHub-Login: Adda0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/na/nanobench/package.nix b/pkgs/by-name/na/nanobench/package.nix
> @@ -0,0 +1,38 @@
> [...]
> +  cmake,
> +}:
> +
> +stdenv.mkDerivation rec {
> +  pname = "nanobench";
> +  version = "4.3.11";
> +
> +  src = fetchFromGitHub {

Can we add an automatic package update script using nixpkgs-update? It should work in this case with GitHub (needs testing using nixpkgs-update <program_name> : manually downgrade the version number and let `nixpkgs-update <program_name>` update the version and hash). See [documentation](https://nix-community.github.io/nixpkgs-update/).
```
passthru.updateScript = nix-update-script { };
```
