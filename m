From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gprename: init at 20230429
Date: Mon, 01 Jan 2024 12:10:56 +0000
Message-ID: <277935.rc1439016491@nixpkgs.nixlore.dev>
In-Reply-To: <277935.patch.934dd380bf23@nixpkgs.nixlore.dev>
References: <277935@nixpkgs.nixlore.dev> <277935.patch.934dd380bf23@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/277935#discussion_r1439016491
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gp/gprename/package.nix b/pkgs/by-name/gp/gprename/package.nix
> @@ -0,0 +1,82 @@
> [...]
> +      --replace '/usr/share' '$(DESTDIR)/share'
> +
> +    substituteInPlace bin/gprename \
> +      --replace '/usr/share' $out/share \
> +      --replace '/usr/local/share' $out/share
> +  '';
> +
> +  makeFlags = [ "DESTDIR=$(out)" ];

It does not support PREFIX?
