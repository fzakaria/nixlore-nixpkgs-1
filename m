From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] apt-mirror: init at 0.5.4
Date: Fri, 05 Jan 2024 03:10:59 +0000
Message-ID: <278162.rc1442459337@nixpkgs.nixlore.dev>
In-Reply-To: <278162.patch.c6e364758ca4@nixpkgs.nixlore.dev>
References: <278162@nixpkgs.nixlore.dev> <278162.patch.c6e364758ca4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/278162#discussion_r1442459337
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ap/apt-mirror/package.nix b/pkgs/by-name/ap/apt-mirror/package.nix
> @@ -0,0 +1,42 @@
> [...]
> +    mkdir -p $out/{bin,share/man/man1,etc,var/spool/apt-mirror}
> +    install -m 755 apt-mirror $out/bin/apt-mirror
> +    pod2man apt-mirror > $out/share/man/man1/apt-mirror.1
> +    install -m 644 mirror.list $out/etc/mirror.list
> +    mkdir -p $out/var/spool/apt-mirror/{mirror,skel,var}
> +
> +    runHook postInstall
> +  '';

Can we use this instead?
```nix
installFlags = [ "PREFIX=$(out)" ];
```
