From: "ju1m" <ju1m@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] nixos/systemd-confinement: support ProtectSystem=/DynamicUser=
Date: Thu, 22 Feb 2024 20:36:42 +0000
Message-ID: <289593.rc1499906139@nixpkgs.nixlore.dev>
In-Reply-To: <289593.rc1494541671@nixpkgs.nixlore.dev>
References: <289593@nixpkgs.nixlore.dev> <289593.rc1494541671@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/289593#discussion_r1499906139
X-GitHub-Login: ju1m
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
> +          RootDirectory = lib.mkForce "/run/confinement/${mkPathSafeName name}";
> +          InaccessiblePaths = [ "-+/run/confinement/${mkPathSafeName name}" ];

So far `systemd-confinement` is [never enabled by default in NixOS](https://discourse.nixos.org/t/nixos-policy-regarding-systemd-confinement/18976), and currently uses `TemporaryFileSystem = "/"` which undermines `RootDirectory=`.
@martinetd and I considered using a `mkOverride`, but `mkForce` being much more often used in `nixos/`, I've kept using it, to indeed make it possible to enable `systemd-confinement` on services which already have a transient `RootDirectory=`, as I don't see the point of using `systemd-confinement` if that's to use anything else than a transient `RootDirectory=`.
On second thought, reusing any transient `RootDirectory=` already set by the service would achieve the same, so I propose to switch to `mkDefault`.
