From: "haylinmoore" <haylinmoore@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] fancy-cat: init at 0.4.0
Date: Sun, 06 Apr 2025 00:58:09 +0000
Message-ID: <390759.rc2030004911@nixpkgs.nixlore.dev>
In-Reply-To: <390759.patch.b8bb358026f6@nixpkgs.nixlore.dev>
References: <390759@nixpkgs.nixlore.dev> <390759.patch.b8bb358026f6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/390759#discussion_r2030004911
X-GitHub-Login: haylinmoore
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fa/fancy-cat/package.nix b/pkgs/by-name/fa/fancy-cat/package.nix
> @@ -0,0 +1,60 @@
> [...]
> +stdenv.mkDerivation {
> +  pname = "fancy-cat";
> +  version = "0.4.0";
> +
> +  src = fetchFromGitHub {
> +    owner = "freref";
> +    repo = "fancy-cat";
> +    rev = "8b073a4dc20d75856f303592ca6ccd46648e2ae6";

The project releases with tags, lets use tag instead of rev
```
tag = version;
```
(this will require you add rec after `mkDerivation` due to referencing a member of the attrset inside the attrset)
