From: "badly-drawn-wizards" <badly-drawn-wizards@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] androidenv fix avd directory, and making config options more available
Date: Mon, 27 Nov 2023 12:21:14 +0000
Message-ID: <265504.rc1406082491@nixpkgs.nixlore.dev>
In-Reply-To: <265504.patch.da977da39ece@nixpkgs.nixlore.dev>
References: <265504@nixpkgs.nixlore.dev> <265504.patch.da977da39ece@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/265504#discussion_r1406082491
X-GitHub-Login: badly-drawn-wizards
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

Shouldn't `lib.optional` be `lib.optionals`?
