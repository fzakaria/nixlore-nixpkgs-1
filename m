From: "hadilq" <hadilq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] androidenv fix avd directory, and making config options more available
Date: Sun, 10 Dec 2023 22:06:11 +0000
Message-ID: <265504.rc1421825249@nixpkgs.nixlore.dev>
In-Reply-To: <265504.rc1416511431@nixpkgs.nixlore.dev>
References: <265504@nixpkgs.nixlore.dev> <265504.rc1416511431@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/265504#discussion_r1421825249
X-GitHub-Login: hadilq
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

finally found some time to make it work. Let me know what do you think [367b6ae](https://github.com/NixOS/nixpkgs/pull/265504/commits/367b6ae0208ebd899b6b98d8801c2a32b1e81596)
