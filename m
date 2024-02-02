From: "octodi" <octodi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] nist-feed: init at 0-unstable-2024-01-20
Date: Fri, 02 Feb 2024 19:29:58 +0000
Message-ID: <284812.rc1476587636@nixpkgs.nixlore.dev>
In-Reply-To: <284812.rc1470102681@nixpkgs.nixlore.dev>
References: <284812@nixpkgs.nixlore.dev> <284812.rc1470102681@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/284812#discussion_r1476587636
X-GitHub-Login: octodi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/nist-feed.nix b/nixos/modules/programs/nist-feed.nix
> @@ -0,0 +1,47 @@
> [...]
> +    };
> +
> +    systemd.user.timers.nist-feed = {
> +        wantedBy = [ "default.target" ];
> +        description = "NIST-Feed timer";
> +        timerConfig = {
> +          Unit = "nist-feed.service";
> +          OnCalendar = "*:0/30";

[Done, it is now configurable](https://github.com/NixOS/nixpkgs/pull/284812/commits/7af570531d8ccb77db2ea6fef0a92c0e9c85d7ad)
