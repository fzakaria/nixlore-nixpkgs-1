From: "aszlig" <aszlig@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] nixos/systemd-confinement: support ProtectSystem=/DynamicUser=
Date: Mon, 29 Apr 2024 20:29:59 +0000
Message-ID: <289593.rc1583711592@nixpkgs.nixlore.dev>
In-Reply-To: <289593.rc1579232024@nixpkgs.nixlore.dev>
References: <289593@nixpkgs.nixlore.dev> <289593.rc1579232024@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/289593#discussion_r1583711592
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

> Oh, good catch! I removed `TemporaryFileSystem = [ "/" ]` because [`ProtectSystem=` invalidates `TemporaryFileSystem=/`](https://github.com/systemd/systemd/issues/18999).

So in theory we should just be able to leave `TemporaryFileSystem = "/";` and it should work for both cases since it will not change the behaviour for the `ProtectSystem`/`DynamicUser` case, do I understand this correctly?
