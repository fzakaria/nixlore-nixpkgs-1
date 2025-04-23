From: "zh4ngx" <zh4ngx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: beeper: should not try to autoupdate
Date: Wed, 23 Apr 2025 22:09:40 +0000
Message-ID: <401086.c2825601951@nixpkgs.nixlore.dev>
In-Reply-To: <401086@nixpkgs.nixlore.dev>
References: <401086@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/401086#issuecomment-2825601951
X-GitHub-Login: zh4ngx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I've tried patching it. and noticed that the other postExtract patch is also not applied, .desktop file gets created etc.
> 
> I think the postExtract attribute is filter out here
> 
> [nixpkgs/pkgs/build-support/appimage/default.nix](https://github.com/NixOS/nixpkgs/blob/cfc9542f42a96874c3303cae0b5832b6b1e2c8bc/pkgs/build-support/appimage/default.nix#L91)
> 
> Line 91 in [cfc9542](/NixOS/nixpkgs/commit/cfc9542f42a96874c3303cae0b5832b6b1e2c8bc)
> 
>  src = extract ( 
>   postExtract = ''
>     # disable creating a desktop file and icon in the home folder during runtime
>     linuxConfigFilename=$out/resources/app/build/main/linux-*.mjs
>     echo "export function registerLinuxConfig() {}" > $linuxConfigFilename
> 
>     # disable auto-updates
>     substituteInPlace $out/resources/app/build/main/main-entry-*.mjs --replace-fail \
>       "userConf.auto_update_disabled" "true"

I submitted this PR to update `appimageTools` to support this: https://github.com/NixOS/nixpkgs/pull/399356

It hasn't been merged yet, but you can try [this branch](https://github.com/zh4ngx/nixpkgs/tree/merge-beeper-appimage) for `v4.0.623` to see it in action.
