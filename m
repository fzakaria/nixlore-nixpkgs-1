From: "aszlig" <aszlig@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] nixos/systemd-confinement: support ProtectSystem=/DynamicUser=
Date: Mon, 19 Feb 2024 13:21:34 +0000
Message-ID: <289593.rc1494541671@nixpkgs.nixlore.dev>
In-Reply-To: <289593.patch.e4bd1e8f9237@nixpkgs.nixlore.dev>
References: <289593@nixpkgs.nixlore.dev> <289593.patch.e4bd1e8f9237@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/289593#discussion_r1494541671
X-GitHub-Login: aszlig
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

Urgh... this sucks :unamused: - we should probably add a subtest to make sure that stuff in `/run` also is as minimal as possible and only contains `/run/systemd/incoming`.
