From: "martinetd" <martinetd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] nixos/systemd-confinement: support ProtectSystem=/DynamicUser=
Date: Sat, 17 Feb 2024 20:05:46 +0000
Message-ID: <289593.rc1493396910@nixpkgs.nixlore.dev>
In-Reply-To: <289593.rc1493388604@nixpkgs.nixlore.dev>
References: <289593@nixpkgs.nixlore.dev> <289593.rc1493388604@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/289593#discussion_r1493396910
X-GitHub-Login: martinetd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/security/systemd-confinement.nix b/nixos/modules/security/systemd-confinement.nix
> @@ -98,8 +98,9 @@ in {
>          wantsAPIVFS = lib.mkDefault (config.confinement.mode == "full-apivfs");
>        in lib.mkIf config.confinement.enable {
>          serviceConfig = {
> -          RootDirectory = "/var/empty";
> -          TemporaryFileSystem = "/";
> +          RuntimeDirectory = [ "confinement/${mkPathSafeName name}" ];

(still not tested) this is actually probably fine, I tested multiple RuntimeDirectory with a path within the chroot dir but using the option normally works as a list, so as long as we're working with services that properly define this as a list it'll work properly.

I don't think there's much we can do if a service defines it as a string though (would need a more complex merge mechanism with mixed types somewhere and I don't know how to do that in nix), we'll need to fix such services when coming accross them...
