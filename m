From: "0xda157" <0xda157@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] plutovg: init at 1.0.0
Date: Thu, 17 Apr 2025 01:09:41 +0000
Message-ID: <398966.rc2048028892@nixpkgs.nixlore.dev>
In-Reply-To: <398966.patch.623ff0f88e7c@nixpkgs.nixlore.dev>
References: <398966@nixpkgs.nixlore.dev> <398966.patch.623ff0f88e7c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/398966#discussion_r2048028892
X-GitHub-Login: 0xda157
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pl/plutovg/package.nix b/pkgs/by-name/pl/plutovg/package.nix
> @@ -0,0 +1,28 @@
> [...]
> +stdenv.mkDerivation rec {
> +  pname = "plutovg";
> +  version = "1.0.0";
> +
> +  src = fetchFromGitHub {
> +    owner = "sammycage";
> +    repo = "plutovg";
> +    tag = "v${version}";

nit: generally finalAttrs is preferred to rec
```suggestion
stdenv.mkDerivation (finalAttrs: {
  pname = "plutovg";
  version = "1.0.0";

  src = fetchFromGitHub {
    owner = "sammycage";
    repo = "plutovg";
    tag = "v${finalAttrs.version}";
```
