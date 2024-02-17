From: "martinetd" <martinetd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] nixos/systemd-confinement: support ProtectSystem=/DynamicUser=
Date: Sat, 17 Feb 2024 19:05:10 +0000
Message-ID: <289593.rc1493388604@nixpkgs.nixlore.dev>
In-Reply-To: <289593.patch.e4bd1e8f9237@nixpkgs.nixlore.dev>
References: <289593@nixpkgs.nixlore.dev> <289593.patch.e4bd1e8f9237@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/289593#discussion_r1493388604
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

I was wondering if any service use this for something already -- we might need to change this to modify the user's value e.g. confinement/name/run/oldvalue if there was one, so they'll have /run/oldvalue in the chroot
(note: after checking I have a couple of services with a RuntimeDirectory and confinement set (miniflux, postgresql), but nothing in there so they probably don't need it... I also have one that actually uses the directory (mpd), so I'll be able to report problem when testing in a bit)
