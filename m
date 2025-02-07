From: "arianvp" <arianvp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Unbork journals audit logs and introduce audit option
Date: Fri, 07 Feb 2025 13:25:30 +0000
Message-ID: <379629.rc1946521740@nixpkgs.nixlore.dev>
In-Reply-To: <379629.rc1946519415@nixpkgs.nixlore.dev>
References: <379629@nixpkgs.nixlore.dev> <379629.rc1946519415@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/379629#discussion_r1946521740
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

OH apparently we conditionalize the existence of this socket with `(!config.boot.isContainer)` further up.   so we have to have that condition here too I guess.

Personally not a big fan of this. The socket already has a `ConditionSecurity=audit`  in it so it won't start in containers; and  not shipping the unit file to save 400 bytes sounds like pre-mature optimization
