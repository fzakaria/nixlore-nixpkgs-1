From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] androidenv fix avd directory, and making config options more available
Date: Fri, 08 Dec 2023 06:41:46 +0000
Message-ID: <265504.rc1419989379@nixpkgs.nixlore.dev>
In-Reply-To: <265504.rc1416511431@nixpkgs.nixlore.dev>
References: <265504@nixpkgs.nixlore.dev> <265504.rc1416511431@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/265504#discussion_r1419989379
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


```
nix-repl> lib.toINI {} { section.foo = "bar"; }  
"[section]\nfoo=bar\n"
```

https://noogle.dev/?selected=%22lib.generators.toINI%22&term=%22toini%22
