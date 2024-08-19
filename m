From: "SigmaSquadron" <SigmaSquadron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] xtf: init at 0-unstable-2024-07-25
Date: Mon, 19 Aug 2024 16:49:12 +0000
Message-ID: <335855.rc1722081223@nixpkgs.nixlore.dev>
In-Reply-To: <335855.rc1722074273@nixpkgs.nixlore.dev>
References: <335855@nixpkgs.nixlore.dev> <335855.rc1722074273@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/335855#discussion_r1722081223
X-GitHub-Login: SigmaSquadron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/xt/xtf/package.nix b/pkgs/by-name/xt/xtf/package.nix
> @@ -0,0 +1,62 @@
> [...]
> +    ++ [ doxygen ];
> +
> +  buildFlags = [ "doxygen" ];
> +
> +  # The Makefile writes the finished objects to $DESTDIR$xtfdir.
> +  installFlags = [
> +    "DESTDIR=$(out)"
> +    "xtfdir=/share/xtf"

Because it'd then build to `/tmp/<temporary build directory>/build/xtf-f37c4574/dist/nix/store/<hash>-xtf-0-unstable-2024-07-25/share/xtf`
