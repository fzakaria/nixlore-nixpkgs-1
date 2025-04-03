From: "NotAShelf" <NotAShelf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/codeberg-pages: init
Date: Thu, 03 Apr 2025 11:55:57 +0000
Message-ID: <395725.rc2026844499@nixpkgs.nixlore.dev>
In-Reply-To: <395725.rc2026798222@nixpkgs.nixlore.dev>
References: <395725@nixpkgs.nixlore.dev> <395725.rc2026798222@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/395725#discussion_r2026844499
X-GitHub-Login: NotAShelf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/codeberg-pages.nix b/nixos/modules/services/web-apps/codeberg-pages.nix
> @@ -0,0 +1,148 @@
> [...]
> +        after = [ "network.target" ];
> +        wantedBy = [ "multi-user.target" ];
> +        environment = cfg.settings;
> +        serviceConfig = {
> +          Type = "simple";
> +          User = cfg.user;
> +          Group = cfg.group;
> +          StateDirectory = cfg.stateDir;

I do not like the idea of restricting the user to `/var/lib` and allow an override only by overriding the systemd service. In my case, for example, I have a detachable storage mount that I want all apps to dump their state in.

I think using `WorkingDirectory` with an absolute path for is the approach here.
