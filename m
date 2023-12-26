From: "nrdxp" <nrdxp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gamescope: 3.12.5 -> 3.13.19
Date: Tue, 26 Dec 2023 05:25:00 +0000
Message-ID: <271422.rc1436247630@nixpkgs.nixlore.dev>
In-Reply-To: <271422.patch.82c9c372777c@nixpkgs.nixlore.dev>
References: <271422@nixpkgs.nixlore.dev> <271422.patch.82c9c372777c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/271422#discussion_r1436247630
X-GitHub-Login: nrdxp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/window-managers/gamescope/default.nix b/pkgs/applications/window-managers/gamescope/default.nix
> @@ -102,15 +110,18 @@ stdenv.mkDerivation {
> [...]
>    ];
>  
>    outputs = [ "out" "lib" ];
>  
>    postUnpack = ''
>      rm -rf source/subprojects/vkroots
> -    ln -s ${vkroots} source/subprojects/vkroots
> +    ln -s ${finalAttrs.vkroots} source/subprojects/vkroots

Should this be labeled as a `# HACK`? Maybe put in the same comment from the description about upstream contrib?
