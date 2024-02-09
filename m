From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] nist-feed: init at 0-unstable-2024-01-20
Date: Fri, 09 Feb 2024 18:15:56 +0000
Message-ID: <284812.rc1484658645@nixpkgs.nixlore.dev>
In-Reply-To: <284812.patch.cbd62b535de5@nixpkgs.nixlore.dev>
References: <284812@nixpkgs.nixlore.dev> <284812.patch.cbd62b535de5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/284812#discussion_r1484658645
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/nist-feed.nix b/nixos/modules/programs/nist-feed.nix
> @@ -0,0 +1,54 @@
> [...]
> +    environment.systemPackages = [ cfg.package ];
> +    systemd.user.services.nist-feed = {
> +        wantedBy = [ "default.target" ];
> +        description = "A notification daemon for CVEs";
> +        path = [ pkgs.curl pkgs.busybox ];
> +        serviceConfig = {
> +          Type = "oneshot";
> +          ExecStart = "${cfg.package}/bin/nist-feed ${cfg.extraArgs}";

```suggestion
          ExecStart = "${cfg.package}/bin/nist-feed ${escapeShellArgs cfg.extraArgs}";
```
