From: "numinit" <numinit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] mattermost: 9.11.11 -> 10.5.2; use formats.json; squash systemd-tmpfiles warning
Date: Sun, 26 Jan 2025 00:54:16 +0000
Message-ID: <376838.rc1929635112@nixpkgs.nixlore.dev>
In-Reply-To: <376838.patch.9f23ed664437@nixpkgs.nixlore.dev>
References: <376838@nixpkgs.nixlore.dev> <376838.patch.9f23ed664437@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/376838#discussion_r1929635112
X-GitHub-Login: numinit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/mattermost.nix b/nixos/modules/services/web-apps/mattermost.nix
> @@ -756,7 +767,7 @@ in
>            "d= ${tempDir} 0750 ${cfg.user} ${cfg.group} - -"
>  
>            # Ensure that pluginDir is a directory, as it could be a symlink on prior versions.
> -          "r- ${pluginDir} - - - - -"

These `r-` caused the warning ("unable to remove..."). `d=` will make sure they're a directory instead of a symlink to one.
