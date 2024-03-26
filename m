From: "danth" <danth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ocis-bin: init at 5.0.0
Date: Tue, 26 Mar 2024 20:01:50 +0000
Message-ID: <296679.rc1540023385@nixpkgs.nixlore.dev>
In-Reply-To: <296679.rc1539969716@nixpkgs.nixlore.dev>
References: <296679@nixpkgs.nixlore.dev> <296679.rc1539969716@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/296679#discussion_r1540023385
X-GitHub-Login: danth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/ocis.nix b/nixos/modules/services/web-apps/ocis.nix
> @@ -0,0 +1,133 @@
> [...]
> +      createHome = true;
> +      description = "ownCloud Infinite Scale daemon user";
> +    };
> +
> +    users.groups.${cfg.group} = { };
> +
> +    systemd = {
> +      packages = [ pkgs.ocis-bin ];

To clarify, `systemd.packages` would only be necessary if the package contained a file such as `share/systemd/system/ocis.service`. This is generally used when a systemd service definition was already provided by the upstream developers, and we want to reuse it without converting it into Nix.
