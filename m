From: "aij" <aij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/firefox: Fix package references
Date: Sat, 21 Oct 2023 21:53:16 +0000
Message-ID: <262617.rc1367802821@nixpkgs.nixlore.dev>
In-Reply-To: <262617.rc1367802600@nixpkgs.nixlore.dev>
References: <262617@nixpkgs.nixlore.dev> <262617.rc1367802600@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/262617#discussion_r1367802821
X-GitHub-Login: aij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/firefox.nix b/nixos/modules/programs/firefox.nix
> @@ -224,11 +224,11 @@ in
>          extraPrefs = cfg.autoConfig;
>          extraNativeMessagingHosts =
>            old.extraNativeMessagingHosts or []
> -          ++ optional nmh.ff2mpv ff2mpv
> -          ++ optional nmh.euwebid web-eid-app
> +          ++ optional nmh.ff2mpv pkgs.ff2mpv
> +          ++ optional nmh.euwebid pkgs.web-eid-app
>            ++ optional nmh.gsconnect gnomeExtensions.gsconnect

I'm not sure why, but that one didn't seem to be a problem.  I can add it too though.
