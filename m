From: "asymmetric" <asymmetric@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] btrfs-list: init at 2.3
Date: Tue, 29 Oct 2024 13:22:34 +0000
Message-ID: <351468.rc1820789791@nixpkgs.nixlore.dev>
In-Reply-To: <351468.rc1819303723@nixpkgs.nixlore.dev>
References: <351468@nixpkgs.nixlore.dev> <351468.rc1819303723@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/351468#discussion_r1820789791
X-GitHub-Login: asymmetric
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

> The most special problem here is when many people tried to migrate the package from using rec to the finalAttrs pattern, they ignored with lib; version in changelog, causing it to become lib.version, which already shows this pattern is misleading.

Do you have an example of this? As I don't fully understand what you mean.

Anyway, I'll make the change, as I trust you that it's been discussed and agreed upon not to use it in this case (although it's still used for `meta` extensively in nixpkgs, and I don't know if anyone is planning on removing it en masse?)
