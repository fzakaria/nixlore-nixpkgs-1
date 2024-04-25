From: "aszlig" <aszlig@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] nixos/systemd-confinement: support ProtectSystem=/DynamicUser=
Date: Thu, 25 Apr 2024 10:17:21 +0000
Message-ID: <289593.rc1579232024@nixpkgs.nixlore.dev>
In-Reply-To: <289593.patch.e4bd1e8f9237@nixpkgs.nixlore.dev>
References: <289593@nixpkgs.nixlore.dev> <289593.patch.e4bd1e8f9237@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/289593#discussion_r1579232024
X-GitHub-Login: aszlig
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/security/systemd-confinement.nix b/nixos/modules/security/systemd-confinement.nix
> @@ -98,8 +105,11 @@ in {
>          wantsAPIVFS = lib.mkDefault (config.confinement.mode == "full-apivfs");
>        in lib.mkIf config.confinement.enable {
>          serviceConfig = {
> -          RootDirectory = "/var/empty";
> -          TemporaryFileSystem = "/";

I've refactored the NixOS test and while working on parametrising the subtests over root/static-user/dynamic-user I found that when using a static user, the root directory is now writable. This is obviously not what we want and setting `TemporaryFileSystem = "/";` here avoids this for both static and dynamic users.

So before I simply re-introduce this option: Is there a particular reason why you removed this?

**edit:** Testing by re-introducing this option seems to work even in the `DynamicUser` case, so maybe something in upstream `systemd` has fixed this very combination of options (I faintly remember that option to be problematic, but not exactly *why* anymore). ~~Will try with an older `systemd` version to check if this is the case...~~ Went back to ancient stuff such as `systemd` version 242, but even there it seems to work. :thinking:
