From: "jopejoe1" <jopejoe1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos: add option `hardware.enableAllHardware`
Date: Thu, 12 Dec 2024 09:03:56 +0000
Message-ID: <364479.rc1881660649@nixpkgs.nixlore.dev>
In-Reply-To: <364479.patch.4e77d446f77d@nixpkgs.nixlore.dev>
References: <364479@nixpkgs.nixlore.dev> <364479.patch.4e77d446f77d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/364479#discussion_r1881660649
X-GitHub-Login: jopejoe1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/hardware/all-hardware.nix b/nixos/modules/hardware/all-hardware.nix
> @@ -0,0 +1,175 @@
> [...]
> +in
> +{
> +
> +  options = {
> +    hardware.enableAllHardware = lib.mkEnableOption "Enable support for most hardware";
> +  };
> +
> +  config = {

```suggestion
  config = lib.mkIf config.hardware.enableAllHardware {
```
