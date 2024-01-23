From: "jbgi" <jbgi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] simplex-chat-desktop: 5.4.2 -> 5.4.4
Date: Tue, 23 Jan 2024 09:27:17 +0000
Message-ID: <280495.rc1462972019@nixpkgs.nixlore.dev>
In-Reply-To: <280495.rc1462603581@nixpkgs.nixlore.dev>
References: <280495@nixpkgs.nixlore.dev> <280495.rc1462603581@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/280495#discussion_r1462972019
X-GitHub-Login: jbgi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/si/simplex-chat-desktop/package.nix b/pkgs/by-name/si/simplex-chat-desktop/package.nix
> @@ -1,15 +1,19 @@
> [...]
>    src = fetchurl {
>      url = "https://github.com/simplex-chat/simplex-chat/releases/download/v${version}/simplex-desktop-x86_64.AppImage";
> -    hash = "sha256-t9wFOKGmy/mGFtETv1EkturAM4Swq1q/zoegpQ7dcrc=";
> +    hash = "sha256-FvYC4UioPij8t48CkFxuxJedOOPOf7Gw8cFj99Eyfbo=";
> +  } // {
> +    # To help nix-update generating correct Diff url:
> +    rev = "refs/tags/v${version}";
>    };

just tried, and I'm getting
```
+ echo '   git commit -m '\''simplex-chat-desktop: None -> 5.5.0-beta.2'\'''
+ /nix/store/92nw1lkfpm3rxcsaw625zvbddq74cg07-common-updater-scripts/bin/update-source-version simplex-chat-desktop 5.5.0-beta.2
update-source-version: error: Couldn't figure out where out where to patch in new version in 'simplex-chat-desktop'!


--- SHOWING ERROR LOG FOR simplex-chat-desktop-5.4.2 ----------------------
The update script for simplex-chat-desktop-5.4.2 failed with exit code 1
```
maybe I can just remove the rev and open an issue on nix-update to add on option to skip generating the Diff url.
