From: "phanirithvij" <phanirithvij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] a-keys-path: init at 0.7.1
Date: Fri, 28 Feb 2025 08:01:29 +0000
Message-ID: <373994.rc1974971691@nixpkgs.nixlore.dev>
In-Reply-To: <373994.rc1928671001@nixpkgs.nixlore.dev>
References: <373994@nixpkgs.nixlore.dev> <373994.rc1928671001@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/373994#discussion_r1974971691
X-GitHub-Login: phanirithvij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/a-/a-keys-path/package.nix b/pkgs/by-name/a-/a-keys-path/package.nix
> @@ -0,0 +1,116 @@
> [...]
> +    libXrender
> +    libglvnd
> +  ];
> +
> +  desktopItems = [
> +    (makeDesktopItem {
> +      name = "a-keys-path";
> +      exec = "a-keys-path";

I am changing it back to not use the absolute nix store path but just the executable name.

I've tried it in a vm with xfce desktop and whiskermenu, and the desktop had to be restarted for the desktopItem to reflect the new package after a switch.
But with the executable name, the new version will be launched when launched from the applications menu, without the need to restart the desktop.
