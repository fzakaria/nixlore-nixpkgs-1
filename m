From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] nist-feed: init at 0-unstable-2024-01-20
Date: Mon, 15 Apr 2024 13:54:59 +0000
Message-ID: <284812.rc1565841920@nixpkgs.nixlore.dev>
In-Reply-To: <284812.patch.cbd62b535de5@nixpkgs.nixlore.dev>
References: <284812@nixpkgs.nixlore.dev> <284812.patch.cbd62b535de5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/284812#discussion_r1565841920
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/nist-feed.nix b/nixos/modules/programs/nist-feed.nix
> @@ -0,0 +1,54 @@
> [...]
> +  config = mkIf cfg.enable {
> +    environment.systemPackages = [ cfg.package ];
> +    systemd.user.services.nist-feed = {
> +        wantedBy = [ "default.target" ];
> +        description = "A notification daemon for CVEs";
> +        serviceConfig = {
> +          Type = "oneshot";
> +          ExecStart = "${cfg.package}/bin/nist-feed ${escapeShellArgs cfg.extraArgs}";

```suggestion
          ExecStart = "${lib.getExe cfg.package} ${escapeShellArgs cfg.extraArgs}";
```
