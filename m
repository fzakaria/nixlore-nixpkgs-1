From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] beidconnect: init at 2.10
Date: Sun, 18 Aug 2024 20:56:27 +0000
Message-ID: <335607.rc1721054884@nixpkgs.nixlore.dev>
In-Reply-To: <335607.r2244393470@nixpkgs.nixlore.dev>
References: <335607@nixpkgs.nixlore.dev> <335607.r2244393470@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/335607#discussion_r1721054884
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/browsers/firefox/wrapper.nix b/pkgs/applications/networking/browsers/firefox/wrapper.nix
> @@ -73,6 +73,7 @@ let
>  
>        allNativeMessagingHosts = builtins.map lib.getBin (
>          nativeMessagingHosts
> +          ++ deprecatedNativeMessagingHost "enableBeidconnect" beidconnect

These are to replace settings that were deprecated. We shouldn’t add more. You’re meant to set `nativeMessagingHosts` directly.
