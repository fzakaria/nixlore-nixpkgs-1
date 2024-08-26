From: "smancill" <smancill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] legba: fix darwin build
Date: Mon, 26 Aug 2024 03:47:28 +0000
Message-ID: <336084.rc1730626366@nixpkgs.nixlore.dev>
In-Reply-To: <336084.patch.b6ee59f2a204@nixpkgs.nixlore.dev>
References: <336084@nixpkgs.nixlore.dev> <336084.patch.b6ee59f2a204@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/336084#discussion_r1730626366
X-GitHub-Login: smancill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/le/legba/package.nix b/pkgs/by-name/le/legba/package.nix
> @@ -21,7 +23,9 @@ rustPlatform.buildRustPackage rec {
>    cargoHash = "sha256-viDfJ214Zf5segjrLSTbHav5T5e219NAF+MvuPow+JQ=";
>  
>    nativeBuildInputs = [ cmake pkg-config ];
> -  buildInputs = [ openssl.dev samba ];
> +  buildInputs = [ openssl.dev samba ] ++ lib.optional stdenv.isDarwin [

```suggestion
  buildInputs = [ openssl.dev samba ] ++ lib.optionals stdenv.isDarwin [
```
