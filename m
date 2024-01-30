From: "octodi" <octodi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] nist-feed: init at 0-unstable-2024-01-20
Date: Tue, 30 Jan 2024 06:15:32 +0000
Message-ID: <284812.rc1470641252@nixpkgs.nixlore.dev>
In-Reply-To: <284812.rc1470102681@nixpkgs.nixlore.dev>
References: <284812@nixpkgs.nixlore.dev> <284812.rc1470102681@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/284812#discussion_r1470641252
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

I also thought the same, but then aligned with the [source](https://github.com/D3vil0p3r/NIST-Feed/blob/main/nist-feed#L348C32-L348C132)
