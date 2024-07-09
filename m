From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [24.05] nixos/ollama: make overrides compatible with unstable package
Date: Tue, 09 Jul 2024 14:04:49 +0000
Message-ID: <325791.rc1670593410@nixpkgs.nixlore.dev>
In-Reply-To: <325791.patch.f95457b3e891@nixpkgs.nixlore.dev>
References: <325791@nixpkgs.nixlore.dev> <325791.patch.f95457b3e891@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/325791#discussion_r1670593410
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/ollama.nix b/nixos/modules/services/misc/ollama.nix
> @@ -3,12 +3,19 @@ let
>    inherit (lib) types;
>  
>    cfg = config.services.ollama;
> -  ollamaPackage = cfg.package.override {
> +
> +  stableOverrides = {

I'd still have preferred `optionalAttrs` over independent branches, something like

```
let
  newArgs = prevArgs: {
    # ...
  } // lib.optionalArgs (prevArgs ? linuxPackages) {
    # ...
  }
in cfg.package.override newArgs
```

...but that's your call
