From: "presto8" <presto8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/greenclip: restart daemon if it exits
Date: Sun, 21 Apr 2024 13:21:05 +0000
Message-ID: <303859.rc1573751001@nixpkgs.nixlore.dev>
In-Reply-To: <303859.rc1573673486@nixpkgs.nixlore.dev>
References: <303859@nixpkgs.nixlore.dev> <303859.rc1573673486@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/303859#discussion_r1573751001
X-GitHub-Login: presto8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/greenclip.nix b/nixos/modules/services/misc/greenclip.nix
> @@ -18,7 +18,11 @@ in {
>        description = "greenclip daemon";
>        wantedBy = [ "graphical-session.target" ];
>        after    = [ "graphical-session.target" ];
> -      serviceConfig.ExecStart = "${cfg.package}/bin/greenclip daemon";
> +      serviceConfig = {
> +        ExecStart = "${cfg.package}/bin/greenclip daemon";
> +        OOMScoreAdjust = "-999";

Excellent point and thanks for taking the time to research it and provide such a nice summary! You are 100% right, restarting greenclip is enough in this case as it will just reload its history from disk. I'll update the PR to remove the OOM adjust.
