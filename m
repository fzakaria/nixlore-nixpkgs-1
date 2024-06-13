From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/xss-lock: warn and exit if DISPLAY unset
Date: Thu, 13 Jun 2024 18:58:26 +0000
Message-ID: <319435.rc1638746105@nixpkgs.nixlore.dev>
In-Reply-To: <319435.patch.e87b7074d99f@nixpkgs.nixlore.dev>
References: <319435@nixpkgs.nixlore.dev> <319435.patch.e87b7074d99f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/319435#discussion_r1638746105
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/xss-lock.nix b/nixos/modules/programs/xss-lock.nix
> @@ -31,6 +31,13 @@ in
>        description = "XSS Lock Daemon";
>        wantedBy = [ "graphical-session.target" ];
>        partOf = [ "graphical-session.target" ];
> +      serviceConfig.ExecStartPre = lib.mkIf (config.services.xserver.displayManager.startx.enable) pkgs.writers.writeBash "xss-lock-prereqs" ''

You're missing parenthesis around writeBash. Anyway, it's better to do:
```suggestion
      preStart = lib.mkIf config.services.xserver.displayManager.startx.enable)  ''
```
