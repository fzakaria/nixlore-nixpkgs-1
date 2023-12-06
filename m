From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] androidenv fix avd directory, and making config options more available
Date: Wed, 06 Dec 2023 01:23:25 +0000
Message-ID: <265504.rc1416511431@nixpkgs.nixlore.dev>
In-Reply-To: <265504.patch.da977da39ece@nixpkgs.nixlore.dev>
References: <265504@nixpkgs.nixlore.dev> <265504.patch.da977da39ece@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/265504#discussion_r1416511431
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/mobile/androidenv/emulate-app.nix b/pkgs/development/mobile/androidenv/emulate-app.nix
> @@ -1,16 +1,26 @@
> [...]
> +, app ? null
>  , platformVersion ? "33"
>  , abiVersion ? "armeabi-v7a"
>  , systemImageType ? "default"
> -, enableGPU ? false
> -, extraAVDFiles ? []
> +, enableGPU ? false # Enable GPU acceleration. It's deprecated, instead use `configOptions` below.
> +, configOptions ? (

would it make sense to turn this into an attribute set? Then it would compose better in cases where multiple overrides are stacked.
