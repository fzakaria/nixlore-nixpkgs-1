From: "jopejoe1" <jopejoe1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libvisual: 0.4.1 -> 0.4.2
Date: Thu, 31 Oct 2024 17:06:17 +0000
Message-ID: <350851.rc1824850410@nixpkgs.nixlore.dev>
In-Reply-To: <350851@nixpkgs.nixlore.dev>
References: <350851@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/350851#discussion_r1824850410
X-GitHub-Login: jopejoe1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libvisual/default.nix b/pkgs/development/libraries/libvisual/default.nix
> @@ -1,51 +1,35 @@
> [...]
> -  src = fetchurl {
> -    url = "mirror://sourceforge/libvisual/${pname}-${version}.tar.gz";
> -    hash = "sha256-qhKHdBf3bTZC2fTHIzAjgNgzF1Y51jpVZB0Bkopd230=";
> +  src = fetchFromGitHub {
> +    owner = "Libvisual";
> +    repo = pname;
> +    rev = "${pname}-${version}";
> +    hash = "sha256-bDnpQODXB2Z6hezVoh7c6cklp6qpyDzVBAnwZD8Gros=";

Fetchers should not be bound to pname.

```suggestion
  src = fetchFromGitHub {
    owner = "Libvisual";
    repo = "libvisual";
    rev = "libvisual-${version}";
    hash = "sha256-bDnpQODXB2Z6hezVoh7c6cklp6qpyDzVBAnwZD8Gros=";
```
