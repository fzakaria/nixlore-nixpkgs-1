From: "presto8" <presto8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/xss-lock: warn and exit if DISPLAY unset
Date: Thu, 13 Jun 2024 20:09:03 +0000
Message-ID: <319435.rc1638816125@nixpkgs.nixlore.dev>
In-Reply-To: <319435.rc1638746105@nixpkgs.nixlore.dev>
References: <319435@nixpkgs.nixlore.dev> <319435.rc1638746105@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/319435#discussion_r1638816125
X-GitHub-Login: presto8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/xss-lock.nix b/nixos/modules/programs/xss-lock.nix
> @@ -31,6 +31,13 @@ in
>        description = "XSS Lock Daemon";
>        wantedBy = [ "graphical-session.target" ];
>        partOf = [ "graphical-session.target" ];
> +      serviceConfig.ExecStartPre = lib.mkIf (config.services.xserver.displayManager.startx.enable) pkgs.writers.writeBash "xss-lock-prereqs" ''

Thanks, I didn't know about preStart. It runs it as bash? I'll give it a try.
