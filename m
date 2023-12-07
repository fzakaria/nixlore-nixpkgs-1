From: "hadilq" <hadilq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] androidenv fix avd directory, and making config options more available
Date: Thu, 07 Dec 2023 14:45:26 +0000
Message-ID: <265504.rc1419078302@nixpkgs.nixlore.dev>
In-Reply-To: <265504.rc1416511431@nixpkgs.nixlore.dev>
References: <265504@nixpkgs.nixlore.dev> <265504.rc1416511431@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/265504#discussion_r1419078302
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

@pbsds sorry for late reply! that actually makes sense, but it would be a little bit more complicated than what we currently have. In current code we just append the config option to the end of the config.ini file, acting like a `key = value` is just a row, but with attribute set we are demanding more information, which will lead to parsing config.ini file, then modify it and serialize it back. I'll try to test that out to see how bad it could get. thanks for the idea.
