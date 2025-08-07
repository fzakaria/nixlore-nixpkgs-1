From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] meshlab{,-unstable}: add darwin support
Date: Thu, 07 Aug 2025 09:45:31 +0000
Message-ID: <396295.rc2259738421@nixpkgs.nixlore.dev>
In-Reply-To: <396295.patch.070969a90ff8@nixpkgs.nixlore.dev>
References: <396295@nixpkgs.nixlore.dev> <396295.patch.070969a90ff8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/396295#discussion_r2259738421
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/le/levmar/package.nix b/pkgs/by-name/le/levmar/package.nix
> @@ -4,19 +4,24 @@
> [...]
> +stdenv.mkDerivation (finalAttrs: {
>    pname = "levmar";
>    version = "2.6";
>  
>    src = fetchurl {
> -    url = "https://www.ics.forth.gr/~lourakis/levmar/${pname}-${version}.tgz";
> -    sha256 = "1mxsjip9x782z6qa6k5781wjwpvj5aczrn782m9yspa7lhgfzx1v";
> +    url = "https://www.ics.forth.gr/~lourakis/levmar/${finalAttrs.pname}-${finalAttrs.version}.tgz";

We should not use finalAttrs.pname as that is wrong when changed. Please use the literal string.
