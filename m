From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] NixOS Integration Tests on macOS: Remove some obstacles (ulimit, requiredSystemFeatures)
Date: Tue, 24 Oct 2023 18:37:37 +0000
Message-ID: <261694.rc1370666096@nixpkgs.nixlore.dev>
In-Reply-To: <261694.rc1365453573@nixpkgs.nixlore.dev>
References: <261694@nixpkgs.nixlore.dev> <261694.rc1365453573@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/261694#discussion_r1370666096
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

I think this could be set in this module, here

https://github.com/NixOS/nixpkgs/blob/589c74ae5db720612899c5b6f6e8dcdc1b97a8fc/nixos/lib/testing/nodes.nix#L29

I can't think of a situation where `host.pkgs` and `hostPkgs` should not have the same value.
