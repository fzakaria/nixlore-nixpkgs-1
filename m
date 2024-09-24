From: "amarshall" <amarshall@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/zfs: remove incorrect conditional use of spl kmod; remove `with`s
Date: Tue, 24 Sep 2024 18:54:27 +0000
Message-ID: <344271.rc1773862568@nixpkgs.nixlore.dev>
In-Reply-To: <344271.patch.bec753ddfc29@nixpkgs.nixlore.dev>
References: <344271@nixpkgs.nixlore.dev> <344271.patch.bec753ddfc29@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/344271#discussion_r1773862568
X-GitHub-Login: amarshall
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/tasks/filesystems/zfs.nix b/nixos/modules/tasks/filesystems/zfs.nix
> @@ -593,7 +593,7 @@ in
>  
>        boot.initrd = mkIf inInitrd {
>          # spl has been removed in ≥ 2.2.0.
> -        kernelModules = [ "zfs" ] ++ lib.optional (lib.versionOlder "2.2.0" version) "spl";
> +        kernelModules = [ "zfs" ] ++ lib.optional (lib.versionOlder "2.2.0" cfgZfs.package.version) "spl";

Now that I look at this, though, isn’t this backwards? I.e. it should have been `lib.versionOlder cfgZfs.package.version "2.2.0"`? I don’t know what to make of it passing both before and after this change…makes me think it should just be removed and be simply `[ "zfs" ]` without the optional.
