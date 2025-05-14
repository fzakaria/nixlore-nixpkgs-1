From: "leona-ya" <leona-ya@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] x2gokdriveclient: init at 0.0.0.1-unstable-2025-09-10
Date: Wed, 14 May 2025 20:48:37 +0000
Message-ID: <400046.rc2089729562@nixpkgs.nixlore.dev>
In-Reply-To: <400046.patch.840f68ebe868@nixpkgs.nixlore.dev>
References: <400046@nixpkgs.nixlore.dev> <400046.patch.840f68ebe868@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/400046#discussion_r2089729562
X-GitHub-Login: leona-ya
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/remote/x2gokdriveclient/default.nix b/pkgs/applications/networking/remote/x2gokdriveclient/default.nix
> @@ -0,0 +1,66 @@
> [...]
> +
> +stdenv.mkDerivation rec {
> +  pname = "x2gokdriveclient";
> +  version = "0.0.0.1";
> +
> +  src = fetchurl {
> +    url = "https://code.x2go.org/releases/source/x2gokdriveclient/x2gokdriveclient-${version}.tar.gz";
> +    sha256 = "XO6McNZUEQ67TIa9AMHb0qVb5q4kHkZef6GMhpbDdvs=";

This should now be `hash` (a preparation for future migrations), i.e.

```suggestion
    hash = "sha256-XO6McNZUEQ67TIa9AMHb0qVb5q4kHkZef6GMhpbDdvs=";
```
