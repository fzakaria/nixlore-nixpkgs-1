From: "mkg20001" <mkg20001@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] Support Web builds in buildFlutterApplication
Date: Fri, 19 Jan 2024 00:25:08 +0000
Message-ID: <281662.rc1458133657@nixpkgs.nixlore.dev>
In-Reply-To: <281662.patch.64f9fa0d2c0a@nixpkgs.nixlore.dev>
References: <281662@nixpkgs.nixlore.dev> <281662.patch.64f9fa0d2c0a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/281662#discussion_r1458133657
X-GitHub-Login: mkg20001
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

could fluffychat be updated in this pr aswell? latest is v1.17.1 https://github.com/krille-chan/fluffychat/releases/tag/v1.17.1
