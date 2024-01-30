From: "WilliButz" <WilliButz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/boot.uki: allow partial overrides of default UKI settings
Date: Tue, 30 Jan 2024 23:28:28 +0000
Message-ID: <285114.rc1472112770@nixpkgs.nixlore.dev>
In-Reply-To: <285114.rc1472103734@nixpkgs.nixlore.dev>
References: <285114@nixpkgs.nixlore.dev> <285114.rc1472103734@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/285114#discussion_r1472112770
X-GitHub-Login: WilliButz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/boot/uki.nix b/nixos/modules/system/boot/uki.nix
> @@ -51,16 +51,16 @@ in
>      else
>        "nixos");
>  
> -    boot.uki.settings = lib.mkOptionDefault {
> +    boot.uki.settings = {

correct, with 
```
boot.uki.settings = lib.mkOptionDefault { UKI = { ... }; };
```
here in the module and the nixos configuration
```
boot.uki.settings.UKI.Uname = "foobar";
```
following ukify config is the result:
```ini
[UKI]
Uname=foobar
```
