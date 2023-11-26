From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] NixOS Integration Tests on macOS: Remove some obstacles (ulimit, requiredSystemFeatures)
Date: Sun, 26 Nov 2023 19:18:50 +0000
Message-ID: <261694.rc1405462901@nixpkgs.nixlore.dev>
In-Reply-To: <261694.rc1365453573@nixpkgs.nixlore.dev>
References: <261694@nixpkgs.nixlore.dev> <261694.rc1365453573@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/261694#discussion_r1405462901
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/lib/testing/macos-host.nix b/nixos/lib/testing/macos-host.nix
> @@ -0,0 +1,17 @@
> +{ config, lib, hostPkgs, ... }:
> +
> +{
> +  config = lib.mkIf hostPkgs.stdenv.hostPlatform.isDarwin {
> +    defaults = {
> +      virtualisation.host.pkgs = hostPkgs;

I meant it like

```diff
 virtualisation.qemu.package = testModuleArgs.config.qemu.package;
+virtualisation.host.pkgs = hostPkgs;
```

ie move the line away from here

```suggestion
```

and into `lib/testing/nodes.nix`.

The `virtualisation.qemu.package` line is unchanged and unrelated.
