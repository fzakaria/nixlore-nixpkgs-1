From: "sikmir" <sikmir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] aprx: init at 2.9.1-unstable-2021-09-21
Date: Sun, 10 Mar 2024 11:27:24 +0000
Message-ID: <293890.rc1518826215@nixpkgs.nixlore.dev>
In-Reply-To: <293890.rc1518815620@nixpkgs.nixlore.dev>
References: <293890@nixpkgs.nixlore.dev> <293890.rc1518815620@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/293890#discussion_r1518826215
X-GitHub-Login: sikmir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ap/aprx/package.nix b/pkgs/by-name/ap/aprx/package.nix
> @@ -0,0 +1,49 @@
> [...]
> +
> +  buildInputs = [ perl ];
> +
> +  CFLAGS = "-fcommon -O2";
> +
> +  configureFlags = [ "--with-erlangstorage" ];
> +
> +  installPhase = ''

Something like this should work:
```nix
  configureFlags = [
    (lib.withFeature true "erlangstorage")
    "--sbindir=$(out)/bin"
    "--sysconfdir=$(out)/etc"
    "--mandir=$(out)/share/man"
  ];

  makeFlags = [ "INSTALL=install" ];

  preInstall = ''
    mkdir -p $out/bin $out/share/man/man8 $out/etc
  '';
```
