From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] nist-feed: init at 0-unstable-2024-01-20
Date: Fri, 09 Feb 2024 18:15:07 +0000
Message-ID: <284812.rc1484657887@nixpkgs.nixlore.dev>
In-Reply-To: <284812.patch.cbd62b535de5@nixpkgs.nixlore.dev>
References: <284812@nixpkgs.nixlore.dev> <284812.patch.cbd62b535de5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/284812#discussion_r1484657887
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/nist-feed.nix b/nixos/modules/programs/nist-feed.nix
> @@ -0,0 +1,54 @@
> [...]
> +  };
> +
> +  config = mkIf cfg.enable {
> +    environment.systemPackages = [ cfg.package ];
> +    systemd.user.services.nist-feed = {
> +        wantedBy = [ "default.target" ];
> +        description = "A notification daemon for CVEs";
> +        path = [ pkgs.curl pkgs.busybox ];

Maybe we can remove these, now that the program has all its dependencies baked in?

```suggestion
```
