From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] btrfs-list: init at 2.3
Date: Mon, 28 Oct 2024 03:21:41 +0000
Message-ID: <351468.rc1818326556@nixpkgs.nixlore.dev>
In-Reply-To: <351468.rc1818119966@nixpkgs.nixlore.dev>
References: <351468@nixpkgs.nixlore.dev> <351468.rc1818119966@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/351468#discussion_r1818326556
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/bt/btrfs-list/package.nix b/pkgs/by-name/bt/btrfs-list/package.nix
> @@ -0,0 +1,36 @@
> [...]
> +
> +  patchPhase = ''
> +    substituteInPlace btrfs-list --replace-fail /usr/bin/perl ${lib.getExe perl}
> +  '';
> +
> +  installPhase = ''
> +    mkdir -p $out/bin
> +    cp btrfs-list $out/bin/

> What's the advantage of doing it this way? I had it that way initially thinking that `install` was atomic, but it actually isn't AFAICT.

At least shorter?

> Also why do we need write permissions on the file we put in the store?

Not a big deal in both ways, as most packages installed by the build system has write permission.
