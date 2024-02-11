From: "9R" <9R@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gmpc: add missing desktop file
Date: Sun, 11 Feb 2024 00:52:41 +0000
Message-ID: <287596.rc1485394777@nixpkgs.nixlore.dev>
In-Reply-To: <287596.rc1485042260@nixpkgs.nixlore.dev>
References: <287596@nixpkgs.nixlore.dev> <287596.rc1485042260@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/287596#discussion_r1485394777
X-GitHub-Login: 9R
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/gmpc/default.nix b/pkgs/applications/audio/gmpc/default.nix
> @@ -56,6 +67,17 @@ stdenv.mkDerivation rec {
>      hicolor-icon-theme
>    ];
>  
> +  desktopItems = [
> +    (makeDesktopItem {

Ah, you are right. After looking into this I found the root cause, why the gmpc.desktop seemed to be missing in my desktop environment. Was an unrelated, local issue/ nix beginner mistake: Errors in XDG_DATA_DIRS environment variable. Closing this PR
