From: "numinit" <numinit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/mattermost: correct file upload directory
Date: Sun, 20 Apr 2025 04:07:37 +0000
Message-ID: <400221.rc2051629736@nixpkgs.nixlore.dev>
In-Reply-To: <400221.patch.a7e52b03c32f@nixpkgs.nixlore.dev>
References: <400221@nixpkgs.nixlore.dev> <400221.patch.a7e52b03c32f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/400221#discussion_r2051629736
X-GitHub-Login: numinit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/mattermost.nix b/nixos/modules/services/web-apps/mattermost.nix
> @@ -867,12 +876,13 @@ in
>              # Logs too.
>              oldLogs="$dataDir/logs"
>              newLogs="$logDir"
> -            if [ "$oldLogs" != "$newLogs" ] && [ -d "$oldLogs" ]; then
> +            if [ "$oldLogs" != "$newLogs" ] && [ -d "$oldLogs" ] && [ ! -f "$newLogs/.initial-created" ]; then

This was happening every launch.
