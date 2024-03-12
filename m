From: "Tochiaha" <Tochiaha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ophcrack-cli: init at 3.8.0
Date: Tue, 12 Mar 2024 14:04:14 +0000
Message-ID: <290113.rc1521528609@nixpkgs.nixlore.dev>
In-Reply-To: <290113.rc1519465862@nixpkgs.nixlore.dev>
References: <290113@nixpkgs.nixlore.dev> <290113.rc1519465862@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/290113#discussion_r1521528609
X-GitHub-Login: Tochiaha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/op/ophcrack-cli/package.nix b/pkgs/by-name/op/ophcrack-cli/package.nix
> @@ -0,0 +1,78 @@
> [...]
> +  dontWrapQtApps = true;
> +
> +  configureFlags = [
> +    "--with-libssl=yes --disable-gui"
> +  ];
> +
> +  env.CFLAGS = toString [
> +    "-I/usr/include/libxml2/libxml"

You are correct, i was running the package build in different linux distro which required i pointed to libxml but it works perfectly without pointing to libxml when i packaged in Ubuntu without it. Thanks!
