From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] nixos/nextcloud: use LoadCredential to read secrets
Date: Wed, 05 Mar 2025 14:24:58 +0000
Message-ID: <367433.rc1981508115@nixpkgs.nixlore.dev>
In-Reply-To: <367433.rc1961997944@nixpkgs.nixlore.dev>
References: <367433@nixpkgs.nixlore.dev> <367433.rc1961997944@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/367433#discussion_r1981508115
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/nextcloud-notify_push.nix b/nixos/modules/services/web-apps/nextcloud-notify_push.nix
> @@ -78,60 +78,73 @@ in
> [...]
> -        User = "nextcloud";
> -        Group = "nextcloud";
> -        RuntimeDirectory = [ "nextcloud-notify_push" ];
> -        Restart = "on-failure";
> -        RestartSec = "5s";
> -        Type = "notify";
> +
> +      nextcloud-notify_push_setup = {

Well, yeah, but we don't do what the setup command usually does. Normally it guides you through configuring and installing notify (the nixos module did all of that already) and as a last step it verifies if things are working. Since we did all the setup steps already, we skip all of that and only use the last part. 😅 So we are kinda abusing the command.
