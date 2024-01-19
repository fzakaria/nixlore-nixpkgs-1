From: "hacker1024" <hacker1024@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] Support Web builds in buildFlutterApplication
Date: Fri, 19 Jan 2024 00:29:28 +0000
Message-ID: <281662.rc1458136005@nixpkgs.nixlore.dev>
In-Reply-To: <281662.rc1458133657@nixpkgs.nixlore.dev>
References: <281662@nixpkgs.nixlore.dev> <281662.rc1458133657@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/281662#discussion_r1458136005
X-GitHub-Login: hacker1024
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/instant-messengers/fluffychat/default.nix b/pkgs/applications/networking/instant-messengers/fluffychat/default.nix
> @@ -59,15 +78,21 @@ flutter313.buildFlutterApplication rec {
> [...]
> -    sourceProvenance = [ sourceTypes.fromSource ];
> -  };
> -}
> +} // lib.optionalAttrs (targetFlutterPlatform == "web") {
> +  prePatch =
> +    # https://github.com/krille-chan/fluffychat/blob/v1.17.1/scripts/prepare-web.sh
> +    let
> +      # Use Olm 1.3.2, the oldest version, for FluffyChat 1.14.1 which depends on olm_flutter 1.2.0.

I don't have the time to do that in the near future. Can it go in a separate PR?
