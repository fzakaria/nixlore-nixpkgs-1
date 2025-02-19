From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] nixos/nextcloud: use LoadCredential to read secrets
Date: Wed, 19 Feb 2025 16:24:50 +0000
Message-ID: <367433.rc1961997944@nixpkgs.nixlore.dev>
In-Reply-To: <367433.patch.432d274c810c@nixpkgs.nixlore.dev>
References: <367433@nixpkgs.nixlore.dev> <367433.patch.432d274c810c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/367433#discussion_r1961997944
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

```suggestion
      nextcloud-notify_push-verify = {
```
We are not really setting up anything, the command is just named misleading.
