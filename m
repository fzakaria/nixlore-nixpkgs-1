From: "martinetd" <martinetd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] nixos/systemd-confinement: support ProtectSystem=/DynamicUser=
Date: Sat, 24 Feb 2024 03:33:10 +0000
Message-ID: <289593.rc1501331003@nixpkgs.nixlore.dev>
In-Reply-To: <289593.rc1494541671@nixpkgs.nixlore.dev>
References: <289593@nixpkgs.nixlore.dev> <289593.rc1494541671@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/289593#discussion_r1501331003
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
> +          RootDirectory = lib.mkForce "/run/confinement/${mkPathSafeName name}";
> +          InaccessiblePaths = [ "-+/run/confinement/${mkPathSafeName name}" ];

Hmm, I had a look at tor and I'm not sure it's going to work so well with confinement anyway? They're adding /etc and /nix/store as BindReadOnlyPaths in their own RootDirectory, so whatever we're binding more precisely won't make the rest of the store go away (didn't try to confine the service but we're not resting existing values as far as I can see)

(They're also setting PrivateTmp so they have a writable tmp directory in there, I'd be surprised if tor actually needs it.. It used to be conditioned to its controlSocket, but that is created in the run dir so woulld probably work without?)

So with that in mind I'd say such services are probably a lost battle, but I also agree it doesn't matter if we use our confinement rootdirectory or the one they set, so `mkDefault` sounds good to me.
