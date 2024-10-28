From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] btrfs-list: init at 2.3
Date: Mon, 28 Oct 2024 15:43:31 +0000
Message-ID: <351468.rc1819303723@nixpkgs.nixlore.dev>
In-Reply-To: <351468.patch.58893dc7e136@nixpkgs.nixlore.dev>
References: <351468@nixpkgs.nixlore.dev> <351468.patch.58893dc7e136@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/351468#discussion_r1819303723
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/bt/btrfs-list/package.nix b/pkgs/by-name/bt/btrfs-list/package.nix
> @@ -0,0 +1,38 @@
> [...]
> +
> +  installPhase = ''
> +    install -D -t $out/bin btrfs-list
> +
> +    wrapProgram $out/bin/btrfs-list --prefix PATH : ${lib.makeBinPath [ btrfs-progs ]}
> +  '';
> +
> +  meta = with lib; {

Also remove `with lib`, thanks
