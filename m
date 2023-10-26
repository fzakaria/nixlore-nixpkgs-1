From: "jshholland" <jshholland@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] teams-for-linux: use electron_27
Date: Thu, 26 Oct 2023 08:40:25 +0000
Message-ID: <263531.rc1372800927@nixpkgs.nixlore.dev>
In-Reply-To: <263531.patch.e722a2712581@nixpkgs.nixlore.dev>
References: <263531@nixpkgs.nixlore.dev> <263531.patch.e722a2712581@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/263531#discussion_r1372800927
X-GitHub-Login: jshholland
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/instant-messengers/teams-for-linux/default.nix b/pkgs/applications/networking/instant-messengers/teams-for-linux/default.nix
> @@ -8,7 +8,7 @@
>  , nodejs
>  , fetchYarnDeps
>  , fixup_yarn_lock
> -, electron_24
> +, electron_27

Perhaps simply accept `electron` as an argument and set the version in `all-packages.nix` as done in e.g. Element Desktop [here](https://github.com/NixOS/nixpkgs/blob/master/pkgs/applications/networking/instant-messengers/element/element-desktop.nix#L11) and [here](https://github.com/NixOS/nixpkgs/blob/master/pkgs/top-level/all-packages.nix#L5210)? It would mean the below changes are unnecessary and also make version overrides easier/clearer in future.
