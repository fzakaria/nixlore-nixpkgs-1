From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] xtf: init at 0-unstable-2024-07-25
Date: Mon, 19 Aug 2024 16:42:45 +0000
Message-ID: <335855.rc1722074273@nixpkgs.nixlore.dev>
In-Reply-To: <335855.patch.b452c2cd2ba1@nixpkgs.nixlore.dev>
References: <335855@nixpkgs.nixlore.dev> <335855.patch.b452c2cd2ba1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/335855#discussion_r1722074273
X-GitHub-Login: AndersonTorres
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

Why not

```suggestion
    "xtfdir=$(out)/share/xtf"
```

?
