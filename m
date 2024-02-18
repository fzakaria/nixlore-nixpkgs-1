From: "martinetd" <martinetd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] nixos/systemd-confinement: support ProtectSystem=/DynamicUser=
Date: Sun, 18 Feb 2024 10:11:47 +0000
Message-ID: <289593.rc1493726108@nixpkgs.nixlore.dev>
In-Reply-To: <289593.rc1493388604@nixpkgs.nixlore.dev>
References: <289593@nixpkgs.nixlore.dev> <289593.rc1493388604@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/289593#discussion_r1493726108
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

Okay, that turned out quite painful as many of the services I use (postgres, mpd, miniflux, matrix-synapse...) define this as a string, and the merge policy fail when we have a list and a string: https://github.com/NixOS/nixpkgs/blob/master/nixos/lib/systemd-unit-options.nix#L20

While I understand where that comes from and it's well intended I don't think it's actually that helpful - I guess if a user overrides some parameter with `serviceConfig.foo = bar` without override because the nixos service doesn't set it, and the nixos service starts adding one all of a sudden they'd be happy to get an error?...
So I'd be tempted to say we should just always concat+filter dups in there and wipe this under the rug, but that might not be satisfying for everyone.

I'm not sure, but as this I have just about as many overrides due to this than I had with dynamicUser = mkForce false, so we probably ought to come up with something here.
