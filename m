From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] nixos/nextcloud: use LoadCredential to read secrets
Date: Wed, 19 Feb 2025 17:21:39 +0000
Message-ID: <367433.rc1962086714@nixpkgs.nixlore.dev>
In-Reply-To: <367433.rc1961997944@nixpkgs.nixlore.dev>
References: <367433@nixpkgs.nixlore.dev> <367433.rc1961997944@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/367433#discussion_r1962086714
X-GitHub-Login: Ma27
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

Uhm... I think it's reasonable to call the service `setup` if the _setup_ command of notify_push is invoked ;)
