From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/iosched: exclude loop devices by default; mention in release notes
Date: Wed, 05 Mar 2025 14:09:30 +0000
Message-ID: <385106.rc1981480863@nixpkgs.nixlore.dev>
In-Reply-To: <385106.patch.54bd09a515fb@nixpkgs.nixlore.dev>
References: <385106@nixpkgs.nixlore.dev> <385106.patch.54bd09a515fb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/385106#discussion_r1981480863
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/hardware/iosched.nix b/nixos/modules/hardware/iosched.nix
> @@ -121,7 +137,11 @@ in
>            (pkgs.writeTextDir "etc/udev/rules.d/98-block-io-scheduler.rules" (
>              concatLines (
>                map (concatStringsSep ", ") (
> -                optional (cfg.defaultScheduler != null) [
> +                optional (cfg.defaultSchedulerExclude != null) [
> +                  ''KERNEL=="${escape cfg.defaultSchedulerExclude}"''
> +                  ''GOTO="defaults_end"''

Ugh I really don't like GOTO but it seems like the only option.

Perhaps add comments around this and the label below so that it's glaringly obvious that the label needs to stay where it is.
