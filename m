From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vimix-cursors: init at 2021-09-18
Date: Wed, 06 Dec 2023 23:37:21 +0000
Message-ID: <266094.rc1418115438@nixpkgs.nixlore.dev>
In-Reply-To: <266094.patch.63dce721985f@nixpkgs.nixlore.dev>
References: <266094@nixpkgs.nixlore.dev> <266094.patch.63dce721985f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/266094#discussion_r1418115438
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/vi/vimix-cursors/package.nix b/pkgs/by-name/vi/vimix-cursors/package.nix
> @@ -0,0 +1,58 @@
> [...]
> +    repo = "vimix-cursors";
> +    rev = "9bc292f40904e0a33780eda5c5d92eb9a1154e9c";
> +    hash = "sha256-zW7nJjmB3e+tjEwgiCrdEe5yzJuGBNdefDdyWvgYIUU=";
> +  };
> +
> +  nativeBuildInputs = [
> +    inkscape
> +    py

`python3Package.cairosvg.out` provides `$out/bin/cairosvg`, so it is (probably?) sufficient to specify the package without putting python3 in `$PATH`.

```suggestion
, python3Packages
, xcursorgen
}:

stdenvNoCC.mkDerivation {
  pname = "vimix-cursors";
  version = "unstable-2021-09-18";

  src = fetchFromGitHub {
    owner = "vinceliuice";
    repo = "vimix-cursors";
    rev = "9bc292f40904e0a33780eda5c5d92eb9a1154e9c";
    hash = "sha256-zW7nJjmB3e+tjEwgiCrdEe5yzJuGBNdefDdyWvgYIUU=";
  };

  nativeBuildInputs = [
    inkscape
    python3Packages.cairosvg
```
