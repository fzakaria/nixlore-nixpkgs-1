From: "ju1m" <ju1m@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] nixos/systemd-confinement: support ProtectSystem=/DynamicUser=
Date: Mon, 19 Feb 2024 19:16:41 +0000
Message-ID: <289593.rc1494945755@nixpkgs.nixlore.dev>
In-Reply-To: <289593.rc1494541671@nixpkgs.nixlore.dev>
References: <289593@nixpkgs.nixlore.dev> <289593.rc1494541671@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/289593#discussion_r1494945755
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

Some services (`tor`, `transmission`, `gonic`, `navidrome`, `biboumi`, `pyload`, `tetrd`, `endlessh`, `shiori`, `freeciv`) are already using a `RuntimeDirectory=` as `RootDirectory=`, `mkForce` is here to switch to `systemd-confinement`'s root.
