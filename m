From: "picnoir" <picnoir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/firmware: make compression configurable
Date: Fri, 13 Dec 2024 14:51:05 +0000
Message-ID: <364924.rc1884051651@nixpkgs.nixlore.dev>
In-Reply-To: <364924.patch.0a9dd5612dbd@nixpkgs.nixlore.dev>
References: <364924@nixpkgs.nixlore.dev> <364924.patch.0a9dd5612dbd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/364924#discussion_r1884051651
X-GitHub-Login: picnoir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/hardware/udev.nix b/nixos/modules/services/hardware/udev.nix
> @@ -346,6 +355,23 @@ in
>  
>    config = lib.mkIf cfg.enable {
>  
> +    assertions = [
> +      {
> +        assertion = config.hardware.firmwareCompression == "zstd" -> config.boot.kernelPackages.kernelAtLeast "5.3";

```suggestion
        assertion = config.hardware.firmwareCompression == "zstd" -> config.boot.kernelPackages.kernelAtLeast "5.19";
```
