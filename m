From: "bobvanderlinden" <bobvanderlinden@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] hwinfo: several improvements
Date: Wed, 21 Aug 2024 07:50:07 +0000
Message-ID: <335909.rc1724589707@nixpkgs.nixlore.dev>
In-Reply-To: <335909.rc1724584908@nixpkgs.nixlore.dev>
References: <335909@nixpkgs.nixlore.dev> <335909.rc1724584908@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/335909#discussion_r1724589707
X-GitHub-Login: bobvanderlinden
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/hw/hwinfo/package.nix b/pkgs/by-name/hw/hwinfo/package.nix
> @@ -30,9 +30,13 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
> -    substituteInPlace hwinfo.pc.in --replace "prefix=/usr" "prefix=$out"
> +    substituteInPlace Makefile \
> +      --replace-fail "/sbin" "/bin" \
> +      --replace-fail "/usr/" "/"
> +    substituteInPlace src/isdn/cdb/Makefile \
> +      --replace-fail "lex isdn_cdb.lex" "flex isdn_cdb.lex"
> +    substituteInPlace hwinfo.pc.in \
> +      --replace-fail "prefix=/usr" "prefix=$out"

Ah sorry, the commit message is indeed misleading 🤦 I'll reword it.
