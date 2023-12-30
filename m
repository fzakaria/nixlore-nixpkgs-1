From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] peertube: 5.2.1 -> 6.0.3
Date: Sat, 30 Dec 2023 01:30:08 +0000
Message-ID: <273769.rc1438454409@nixpkgs.nixlore.dev>
In-Reply-To: <273769.patch.937220442c4c@nixpkgs.nixlore.dev>
References: <273769@nixpkgs.nixlore.dev> <273769.patch.937220442c4c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/273769#discussion_r1438454409
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/peertube.nix b/nixos/modules/services/web-apps/peertube.nix
> @@ -602,25 +599,23 @@ in {
> [...]
>          };
>  
>          # Bypass PeerTube for performance reasons.
>          locations."~ ^/client/(assets/images/(icons/icon-36x36\.png|icons/icon-48x48\.png|icons/icon-72x72\.png|icons/icon-96x96\.png|icons/icon-144x144\.png|icons/icon-192x192\.png|icons/icon-512x512\.png|logo\.svg|favicon\.png|default-playlist\.jpg|default-avatar-account\.png|default-avatar-account-48x48\.png|default-avatar-video-channel\.png|default-avatar-video-channel-48x48\.png))$" = {
>            tryFiles = "/client-overrides/$1 /client/$1 $1";
>            priority = 1310;
> +
> +          extraConfig = nginxCommonHeaders;

If the nginx maintainers wouldn't be against it, we could simplify the code a lot with an option like https://github.com/SuperSandro2000/nixos-modules/blob/master/modules/nginx.nix#L63 :)
