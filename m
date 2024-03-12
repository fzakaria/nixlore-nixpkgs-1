From: "jopejoe1" <jopejoe1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] firefox*: fix collisions due to identical `binaryName`
Date: Tue, 12 Mar 2024 21:22:29 +0000
Message-ID: <294971.rc1522130848@nixpkgs.nixlore.dev>
In-Reply-To: <294971.patch.57c6062191ff@nixpkgs.nixlore.dev>
References: <294971@nixpkgs.nixlore.dev> <294971.patch.57c6062191ff@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/294971#discussion_r1522130848
X-GitHub-Login: jopejoe1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -31535,13 +31535,11 @@ with pkgs;
>  
>    firefox = wrapFirefox firefox-unwrapped { };
>    firefox-beta = wrapFirefox firefox-beta-unwrapped {
> -    nameSuffix = "-beta";
>      desktopName = "Firefox Beta";
>      wmClass = "firefox-beta";
>      icon = "firefox-beta";

`wmClass` and `icon` can also be removed as they get set to the binary name by default
