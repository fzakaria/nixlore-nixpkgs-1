From: "3JlOy-PYCCKUi" <3JlOy-PYCCKUi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] torrentstream: init at 1.0.1.6
Date: Thu, 19 Oct 2023 22:18:55 +0000
Message-ID: <261745.rc1366193927@nixpkgs.nixlore.dev>
In-Reply-To: <261745.rc1366176744@nixpkgs.nixlore.dev>
References: <261745@nixpkgs.nixlore.dev> <261745.rc1366176744@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/261745#discussion_r1366193927
X-GitHub-Login: 3JlOy-PYCCKUi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/torrent/torrentstream.nix b/nixos/modules/services/torrent/torrentstream.nix
> @@ -0,0 +1,53 @@
> [...]
> +        ExecStart = (lib.getExe cfg.package);
> +        Restart = "on-failure";
> +        UMask = "077";
> +        StateDirectory = "torrentstream";
> +        DynamicUser = true;
> +      };
> +      environment = {
> +        WEB_PORT = (toString cfg.port);

No, this will not work
```
error: A definition for option `virtualisation.vmVariant.systemd.services.torrentstream.environment.WEB_PORT' is not of type `null or string or path or package'. Definition values:
```

![](https://0x0.st/s/b__YAurUwvSFENHsTBFjxA/HJjg.png)
