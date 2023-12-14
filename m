From: "quantenzitrone" <quantenzitrone@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] sway*: move to pkgs/by-name && swayfx: wrap like sway
Date: Thu, 14 Dec 2023 20:51:34 +0000
Message-ID: <273762.rc1427270784@nixpkgs.nixlore.dev>
In-Reply-To: <273762.rc1427263776@nixpkgs.nixlore.dev>
References: <273762@nixpkgs.nixlore.dev> <273762.rc1427263776@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/273762#discussion_r1427270784
X-GitHub-Login: quantenzitrone
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sw/sway/package.nix b/pkgs/by-name/sw/sway/package.nix
> @@ -31,8 +31,10 @@ let
>         exec ${lib.optionalString dbusSupport "${dbus}/bin/dbus-run-session"} ${lib.getExe sway} "$@"
>       fi
>     '';
> -in symlinkJoin {
> -  name = "${sway.meta.mainProgram}-${sway.version}";
> +in symlinkJoin rec {
> +  pname = lib.replaceStrings ["-unwrapped"] [""] sway.pname;

then i would have to do the same for swayfx
