From: "arianvp" <arianvp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Unbork journals audit logs and introduce audit option
Date: Fri, 07 Feb 2025 13:23:39 +0000
Message-ID: <379629.rc1946519415@nixpkgs.nixlore.dev>
In-Reply-To: <379629.patch.ff78e34e0b63@nixpkgs.nixlore.dev>
References: <379629@nixpkgs.nixlore.dev> <379629.patch.ff78e34e0b63@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/379629#discussion_r1946519415
X-GitHub-Login: arianvp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/boot/systemd/journald.nix b/nixos/modules/system/boot/systemd/journald.nix
> @@ -116,6 +134,11 @@ in
>          "syslog.socket"
>        ];
>  
> +    systemd.sockets.systemd-journald-audit.wantedBy = [

So upstream systemd allows this to be enabled/disabled with in `.preset` and defaults to enabled. I guess we could mimmick that too here but I don't see harm in always enabling it?
