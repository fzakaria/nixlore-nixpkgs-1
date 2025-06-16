From: "acid-bong" <acid-bong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kapitano: init at 1.1.2
Date: Mon, 16 Jun 2025 05:28:16 +0000
Message-ID: <417133.rc2149072478@nixpkgs.nixlore.dev>
In-Reply-To: <417133.patch.aa8481ac52cf@nixpkgs.nixlore.dev>
References: <417133@nixpkgs.nixlore.dev> <417133.patch.aa8481ac52cf@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/417133#discussion_r2149072478
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ka/kapitano/package.nix b/pkgs/by-name/ka/kapitano/package.nix
> @@ -0,0 +1,124 @@
> [...]
> +stdenv.mkDerivation rec {
> +  pname = "kapitano";
> +  version = "1.1";
> +
> +  src = fetchurl {
> +    url = "https://codeberg.org/zynequ/Kapitano/archive/${version}.tar.gz";
> +    sha256 = "541ff3e04df2b8f602dfd7789d9ee90530b299c170f79bbaab4c4e12a8023a94";
> +  };

Forgot this one: `fetchFromGitea` exists (example: https://github.com/NixOS/nixpkgs/blob/nixos-25.05/pkgs/by-name/ri/river/package.nix#L31-L38)
```suggestion
  src = fetchFromGitea {
    domain = "codeberg.org";
    owner = "zynequ";
    repo = "Kapitano";
    tag = finalAttrs.version;
    hash = "";
  };
```
(generate the hash from the error, it should start with `sha256-` and end with `=`)
