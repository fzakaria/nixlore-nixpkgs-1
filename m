From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vkdevicechooser: init at 1.1
Date: Sun, 04 Aug 2024 14:34:00 +0000
Message-ID: <332235.rc1703232689@nixpkgs.nixlore.dev>
In-Reply-To: <332235.r2217764062@nixpkgs.nixlore.dev>
References: <332235@nixpkgs.nixlore.dev> <332235.r2217764062@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/332235#discussion_r1703232689
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/vulkan-validation-layers/default.nix b/pkgs/development/tools/vulkan-validation-layers/default.nix
> @@ -60,6 +60,16 @@ stdenv.mkDerivation rec {
>      "-Wno-dev"
>    ];
>  
> +  installPhase = ''

If I understood correctly, you are rewriting the whole phase because it does not install certain files.

This being the case, you should put the extra installation under `postInstall` instead.
