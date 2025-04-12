From: "0xda157" <0xda157@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ruri: init at 3.8
Date: Sat, 12 Apr 2025 21:01:34 +0000
Message-ID: <398079.rc2040740258@nixpkgs.nixlore.dev>
In-Reply-To: <398079.patch.8d568e70ed6e@nixpkgs.nixlore.dev>
References: <398079@nixpkgs.nixlore.dev> <398079.patch.8d568e70ed6e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/398079#discussion_r2040740258
X-GitHub-Login: 0xda157
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ru/ruri/package.nix b/pkgs/by-name/ru/ruri/package.nix
> @@ -0,0 +1,39 @@
> [...]
> +stdenv.mkDerivation rec {
> +  pname = "ruri";
> +  version = "3.8";
> +
> +  src = fetchFromGitHub {
> +    owner = "Moe-hacker";
> +    repo = "ruri";
> +    rev = "v${version}";

```suggestion
stdenv.mkDerivation (finalAttrs: {
  pname = "ruri";
  version = "3.8";

  src = fetchFromGitHub {
    owner = "Moe-hacker";
    repo = "ruri";
    rev = "v${finalAttrs.version}";
```
