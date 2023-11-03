From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/17] qt5: fix cross
Date: Fri, 03 Nov 2023 03:16:48 +0000
Message-ID: <264965.rc1381124458@nixpkgs.nixlore.dev>
In-Reply-To: <264965.patch.274da99d2db4@nixpkgs.nixlore.dev>
References: <264965@nixpkgs.nixlore.dev> <264965.patch.274da99d2db4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/264965#discussion_r1381124458
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/browsers/qutebrowser/default.nix b/pkgs/applications/networking/browsers/qutebrowser/default.nix
> @@ -12,6 +12,7 @@
>  , widevine-cdm
>  , enableVulkan ? stdenv.isLinux
>  , vulkan-loader
> +, isQt6 ? false

Could do it automatically with something like

`isQt6 = lib.versions.major qtbase.version == "6";`
zeal and memento have that for qt5
