From: "afh" <afh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] snowsql: Add support for darwin platforms
Date: Fri, 28 Jun 2024 08:37:07 +0000
Message-ID: <320328.rc1658359106@nixpkgs.nixlore.dev>
In-Reply-To: <320328.patch.4846c7a5f20a@nixpkgs.nixlore.dev>
References: <320328@nixpkgs.nixlore.dev> <320328.patch.4846c7a5f20a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/320328#discussion_r1658359106
X-GitHub-Login: afh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/snowsql/linux.nix b/pkgs/applications/misc/snowsql/linux.nix
> @@ -0,0 +1,45 @@
> [...]
> +  openssl,
> +  libxcrypt-legacy,
> +  zlib,
> +  version,
> +  pname,
> +  meta,
> +}:
> +stdenv.mkDerivation rec {

There is a preference to use finalAttrs rather than rec. Note that the newly opened parenthesis needs to be closed at the end of the package (see suggestion).
```suggestion
stdenv.mkDerivation (finalAttrs: {
```
