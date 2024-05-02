From: "aszlig" <aszlig@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] nixos/systemd-confinement: support ProtectSystem=/DynamicUser=
Date: Thu, 02 May 2024 09:35:44 +0000
Message-ID: <289593.rc1587344173@nixpkgs.nixlore.dev>
In-Reply-To: <289593.rc1579232024@nixpkgs.nixlore.dev>
References: <289593@nixpkgs.nixlore.dev> <289593.rc1579232024@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/289593#discussion_r1587344173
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

> it is however incompatible with both `ProtectSystem=full` or `ProtectSystem=true`:

ah, good to know, will add parametrised tests for those options as well.

> To avoid the incompatibilities of `TemporaryFileSystem=/` mentionned above, I suggest to mount `/` read-only in all cases with `ReadOnlyPaths = [ "+/" ]`:

:+1: - will implement that later today or tomorrow.
