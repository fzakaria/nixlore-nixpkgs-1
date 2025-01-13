From: "SigmaSquadron" <SigmaSquadron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] astroterm: init at 1.0.4, maintainers: add da-luce
Date: Mon, 13 Jan 2025 01:18:55 +0000
Message-ID: <373316.rc1912588167@nixpkgs.nixlore.dev>
In-Reply-To: <373316.patch.ae625955d527@nixpkgs.nixlore.dev>
References: <373316@nixpkgs.nixlore.dev> <373316.patch.ae625955d527@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/373316#discussion_r1912588167
X-GitHub-Login: SigmaSquadron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/as/astroterm/package.nix b/pkgs/by-name/as/astroterm/package.nix
> @@ -0,0 +1,72 @@
> [...]
> +  pname = "astroterm";
> +  version = "1.0.3";
> +
> +  src = fetchFromGitHub {
> +    owner = "da-luce";
> +    repo = pname;
> +    rev = "refs/tags/v${version}";
> +    sha256 = "1zgsyh0igw351zv1bd80i8bx93k4lbhvfb26rs8pzjkbpj8b89rm";

```suggestion
    hash = "";
```
Use the newer `hash` pattern, instead of `sha256`. Leave the string blank, and build the package. Nix should then give you a new hash that begins with `sha256-`. Copy that hash here.

Ditto for the `fetchurl` below.
