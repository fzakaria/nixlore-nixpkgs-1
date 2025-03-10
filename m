From: "bengsparks" <bengsparks@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] x11iddle: drop
Date: Mon, 10 Mar 2025 12:59:06 +0000
Message-ID: <388568.rc1987238276@nixpkgs.nixlore.dev>
In-Reply-To: <388568.rc1987163478@nixpkgs.nixlore.dev>
References: <388568@nixpkgs.nixlore.dev> <388568.rc1987163478@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/388568#discussion_r1987238276
X-GitHub-Login: bengsparks
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/x1/x11idle/package.nix b/pkgs/by-name/x1/x11idle/package.nix
> @@ -6,12 +6,12 @@
> [...]
> +stdenv.mkDerivation (finalAttrs: {
>    version = "9.2.4";
>    pname = "x11idle-org";
>  
>    src = fetchurl {
> -    url = "https://code.orgmode.org/bzg/org-mode/raw/release_${version}/contrib/scripts/x11idle.c";
> +    url = "https://code.orgmode.org/bzg/org-mode/raw/release_${finalAttrs.version}/contrib/scripts/x11idle.c";
>      sha256 = "0fc5g57xd6bmghyl214gcff0ni3idv33i3gkr339kgn1mdjljv5g";

`x11idle.c` is apparently [no longer](https://git.savannah.gnu.org/cgit/emacs/org-mode.git/log/?qt=grep&q=x11idle.c) in this repository, so this is probably why you cant fetch it.
