From: "WilliamHsieh" <WilliamHsieh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] tmux-fingers: 1.0.1 -> 2.1.1
Date: Fri, 12 Jan 2024 07:10:17 +0000
Message-ID: <280173.rc1449946108@nixpkgs.nixlore.dev>
In-Reply-To: <280173.rc1448713351@nixpkgs.nixlore.dev>
References: <280173@nixpkgs.nixlore.dev> <280173.rc1448713351@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/280173#discussion_r1449946108
X-GitHub-Login: WilliamHsieh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/tmux-plugins/default.nix b/pkgs/misc/tmux-plugins/default.nix
> @@ -244,23 +244,26 @@ in rec {
> [...]
>      };
> -    nativeBuildInputs = [ pkgs.makeWrapper ];
> +    nativeBuildInputs = [ pkgs.makeWrapper pkgs.crystal pkgs.shards ];
>      postInstall = ''
> -      for f in config.sh tmux-fingers.sh setup-fingers-mode-bindings.sh; do
> -      wrapProgram $target/scripts/$f \
> +      shards build --production
> +      rm -rf $target/*

ah sure, thanks
