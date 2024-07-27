From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] remind: 05.00.01 -> 05.00.02
Date: Sat, 27 Jul 2024 13:38:50 +0000
Message-ID: <330300.rc1693959571@nixpkgs.nixlore.dev>
In-Reply-To: <330300.rc1693703344@nixpkgs.nixlore.dev>
References: <330300@nixpkgs.nixlore.dev> <330300.rc1693703344@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/330300#discussion_r1693959571
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/re/remind/package.nix b/pkgs/by-name/re/remind/package.nix
> @@ -1,32 +1,36 @@
> [...]
> +{
> +  lib,
> +  stdenv,
> +  fetchurl,
> +  tk,
> +  tcllib,
> +  tcl,
> +  tkremind ? true,

I remember that we did an alias for Emacs options.
This should work:

```nix
tkremind ? null,
withGui ? 
if tkremind != null then 
  lib.warn "tkremind is deprecated and should be removed; use withGui instead." tkremind 
else 
  true,
. . . 
```
