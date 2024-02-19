From: "aszlig" <aszlig@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] nixos/systemd-confinement: support ProtectSystem=/DynamicUser=
Date: Mon, 19 Feb 2024 22:21:04 +0000
Message-ID: <289593.rc1495056504@nixpkgs.nixlore.dev>
In-Reply-To: <289593.rc1494541671@nixpkgs.nixlore.dev>
References: <289593@nixpkgs.nixlore.dev> <289593.rc1494541671@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/289593#discussion_r1495056504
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

> `mkForce` is here to switch to `systemd-confinement`'s root.

The issue I see with this is that it makes it non-obvious. If I set `RootDirectory` for a service and get a different one, I'd be very much confused. Without the `mkForce` I'd get an evaluation error that informs me about conflicting values.

So what's the whole motivation behind this? Is it so that it's easier to use `systemd-confinement` downstream?
