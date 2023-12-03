From: "zowoq" <zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] treewide: use `mkPackageOption`
Date: Sun, 03 Dec 2023 22:55:46 +0000
Message-ID: <261702.rc1413228361@nixpkgs.nixlore.dev>
In-Reply-To: <261702.patch.0a37316d6cfe@nixpkgs.nixlore.dev>
References: <261702@nixpkgs.nixlore.dev> <261702.patch.0a37316d6cfe@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/261702#discussion_r1413228361
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/continuous-integration/buildbot/worker.nix b/nixos/modules/services/continuous-integration/buildbot/worker.nix
> @@ -128,12 +128,8 @@ in {
> [...]
>  
> -      package = mkOption {
> -        type = types.package;
> -        default = pkgs.buildbot-worker;
> -        defaultText = literalExpression "pkgs.python3Packages.buildbot-worker";
> -        description = lib.mdDoc "Package to use for buildbot worker.";
> -        example = literalExpression "pkgs.python2Packages.buildbot-worker";
> +      package = mkPackageOption pkgs "python3Packages.buildbot-worker" {

The default was `pkgs.buildbot-worker`. https://github.com/NixOS/nixpkgs/pull/271942
