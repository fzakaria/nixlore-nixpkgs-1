From: "tfc" <tfc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] NixOS Integration Tests on macOS: Remove some obstacles (ulimit, requiredSystemFeatures)
Date: Fri, 20 Oct 2023 12:46:10 +0000
Message-ID: <261694.rc1366927416@nixpkgs.nixlore.dev>
In-Reply-To: <261694.rc1365453573@nixpkgs.nixlore.dev>
References: <261694@nixpkgs.nixlore.dev> <261694.rc1365453573@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/261694#discussion_r1366927416
X-GitHub-Login: tfc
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

so what do you think is the best way to do it? use `!...isLinux` ?
