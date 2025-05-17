From: "pluiedev" <pluiedev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] libansilove: init at 1.4.2
Date: Sat, 17 May 2025 21:55:15 +0000
Message-ID: <408159.rc2094217929@nixpkgs.nixlore.dev>
In-Reply-To: <408159.patch.79927b4ec250@nixpkgs.nixlore.dev>
References: <408159@nixpkgs.nixlore.dev> <408159.patch.79927b4ec250@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/408159#discussion_r2094217929
X-GitHub-Login: pluiedev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/li/libansilove/package.nix b/pkgs/by-name/li/libansilove/package.nix
> @@ -0,0 +1,35 @@
> [...]
> +stdenv.mkDerivation rec {
> +  pname = "libansilove";
> +  version = "1.4.2";
> +
> +  src = fetchFromGitHub {
> +    owner = "ansilove";
> +    repo = "libansilove";
> +    rev = version;

Use the new `tag` field for tagged releases - `rev` should only be used for commit hashes
```suggestion
    tag = version;
```
