From: "sikmir" <sikmir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] certmonger: init at 0.79.19
Date: Mon, 04 Mar 2024 22:07:02 +0000
Message-ID: <290729.rc1511858707@nixpkgs.nixlore.dev>
In-Reply-To: <290729.patch.0b856ad5ff74@nixpkgs.nixlore.dev>
References: <290729@nixpkgs.nixlore.dev> <290729.patch.0b856ad5ff74@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/290729#discussion_r1511858707
X-GitHub-Login: sikmir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ce/certmonger/package.nix b/pkgs/by-name/ce/certmonger/package.nix
> @@ -0,0 +1,150 @@
> [...]
> +
> +    # skip installing /var/lib/certmonger
> +    substituteInPlace src/Makefile.am \
> +      --replace '	mkdir -m 700 -p $(DESTDIR)@CM_STORE' '# mkdir -m 700 -p $(DESTDIR)@CM_STORE'
> +  '';
> +
> +  preConfigure = ''
> +    autoreconf -i -f

What about `autoreconfHook`?
