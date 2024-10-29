From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] btrfs-list: init at 2.3
Date: Tue, 29 Oct 2024 03:07:17 +0000
Message-ID: <351468.rc1820021033@nixpkgs.nixlore.dev>
In-Reply-To: <351468.rc1819303723@nixpkgs.nixlore.dev>
References: <351468@nixpkgs.nixlore.dev> <351468.rc1819303723@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/351468#discussion_r1820021033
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

The `with` keyword expands its scope with a low priority. You need to use evaluation to know which identifiers there are. This is a general problem, so we try to avoid using it on a large scale as much as possible. Small-scale use, neither top-level, nested, or escaping with, is still acceptable.

The most special problem here is when many people tried to migrate the package from using `rec` to the `finalAttrs` pattern, they ignored `with lib; version` in `changelog`, causing it to become lib.version, which already shows this pattern is misleading.
