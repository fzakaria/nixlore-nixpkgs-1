From: "illdefined" <illdefined@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/iosched: exclude loop devices by default; mention in release notes
Date: Thu, 06 Mar 2025 11:29:11 +0000
Message-ID: <385106.rc1983187874@nixpkgs.nixlore.dev>
In-Reply-To: <385106.rc1981480863@nixpkgs.nixlore.dev>
References: <385106@nixpkgs.nixlore.dev> <385106.rc1981480863@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/385106#discussion_r1983187874
X-GitHub-Login: illdefined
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

Not necessary. It’s done already.
