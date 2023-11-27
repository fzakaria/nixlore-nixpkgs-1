From: "hadilq" <hadilq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] androidenv fix avd directory, and making config options more available
Date: Mon, 27 Nov 2023 14:41:36 +0000
Message-ID: <265504.rc1406265529@nixpkgs.nixlore.dev>
In-Reply-To: <265504.rc1406082491@nixpkgs.nixlore.dev>
References: <265504@nixpkgs.nixlore.dev> <265504.rc1406082491@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/265504#discussion_r1406265529
X-GitHub-Login: hadilq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/mobile/androidenv/emulate-app.nix b/pkgs/development/mobile/androidenv/emulate-app.nix
> @@ -1,16 +1,19 @@
> [...]
> +, app ? null
>  , platformVersion ? "33"
>  , abiVersion ? "armeabi-v7a"
>  , systemImageType ? "default"
> -, enableGPU ? false
> -, extraAVDFiles ? []
> +, enableGPU ? false # Enable GPU acceleration
> +, configOptions ? lib.optional enableGPU [ "hw.gpu.enabled=yes" ] # List of options to add in config.ini

@badly-drawn-wizards thanks for the review. Fixed it in https://github.com/NixOS/nixpkgs/pull/265504/commits/b8e1c8203cb7fe0b13de3767b021b9f4622b3eca
