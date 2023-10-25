From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] torrentstream: init at 1.0.1.6
Date: Wed, 25 Oct 2023 17:10:33 +0000
Message-ID: <261745.rc1372080498@nixpkgs.nixlore.dev>
In-Reply-To: <261745.patch.35e26176f1b6@nixpkgs.nixlore.dev>
References: <261745@nixpkgs.nixlore.dev> <261745.patch.35e26176f1b6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/261745#discussion_r1372080498
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/torrent/torrentstream.nix b/nixos/modules/services/torrent/torrentstream.nix
> @@ -0,0 +1,53 @@
> [...]
> +        ExecStart = lib.getExe cfg.package;
> +        Restart = "on-failure";
> +        UMask = "077";
> +        StateDirectory = "torrentstream";
> +        DynamicUser = true;
> +      };
> +      environment = {
> +        WEB_PORT = (toString cfg.port);

Just want to bring up the nit about the parens again.

```suggestion
        WEB_PORT = toString cfg.port;
```
