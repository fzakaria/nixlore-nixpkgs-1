From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/0] draupnir: init at 2.0.0
Date: Thu, 04 Jan 2024 02:18:40 +0000
Message-ID: <274052.rc1441201775@nixpkgs.nixlore.dev>
In-Reply-To: <274052.rc1441184804@nixpkgs.nixlore.dev>
References: <274052@nixpkgs.nixlore.dev> <274052.rc1441184804@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/274052#discussion_r1441201775
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/draupnir/default.nix b/pkgs/servers/draupnir/default.nix
> @@ -0,0 +1,98 @@
> [...]
> +  installPhase = ''
> +    runHook preInstall
> +
> +    mkdir -p $out/share
> +    cp -a . $out/share/draupnir
> +
> +    # include default configuration file
> +    cp $src/config $out/share/draupnir/ -rv

The default config is now part of the package in two locations:

- share/draupnir/config/default.yaml
- share/draupnir/deps/draupnir/config/default.yaml

My suggestion would be to drop this `cp`.
