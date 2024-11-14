From: "LuNeder" <LuNeder@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] porn-vault: init at 0.30.0-rc.11
Date: Thu, 14 Nov 2024 11:59:42 +0000
Message-ID: <355785.rc1842102289@nixpkgs.nixlore.dev>
In-Reply-To: <355785.rc1841997371@nixpkgs.nixlore.dev>
References: <355785@nixpkgs.nixlore.dev> <355785.rc1841997371@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/355785#discussion_r1842102289
X-GitHub-Login: LuNeder
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/po/porn-vault/porn-vault.sh b/pkgs/by-name/po/porn-vault/porn-vault.sh
> @@ -0,0 +1,7 @@
> +#!/bin/sh
> +cd $(mktemp -d)

PV expects to be run on the same workdir as it is stored, so you can’t just do “node $out/…” without cding into it because it will crash.
But we can’t just cd into store, because PV also creates a tmp folder on your current workdir. So if you run it cding into store, it will fail due to the read-only filesystem.

A different approach I used was creating a static /tmp/porn-vault folder and making a symbolic link from $out/share/porn-vault/tmp targeting there. This avoids all the copying (symlinking, actually) stuff, but might interfere if the user were to run more than one PV instance at the same time. Anyhow, I’m not sure how much sense it would make for one to run more than one PV at the same time or if that is even possible (even with the current approach) at all. 

If this is preferred, at installPhase I’d just run the ln command from $out targeting /tmp (is that allowed? A symlink at store targeting something mutable?). On this case, the startup script would be limited into something along the lines of 

```sh
mkdir -p /tmp/porn-vault
cd $out/share/porn-vault
[[ -z "${PV_CONFIG_FOLDER}" ]] || install -Dm111 %izzy%/bin/izzy $PV_CONFIG_FOLDER/izzy
exec %nodejs%/bin/node ./dist/index.js
```

Do note that, tho, the current script doesn’t copy much stuff at all. It makes symbolic links from the mktemp folder. Of course, if done enough without cleaning up then the symlinks could theoretically occupy some disk space, but I’m not sure how realistic that expectation actually is.
The only thing that is copied is the izzy binary, but note that that only happens once! The binary is copied into the user’s config folder, not the tmp folder, so it won’t contribute to the mentioned problem at all. Everything in the mktemp folder is a symbolic link (other than the tmp folder porn-vault makes, but that’s usually empty when porn-vault is powered off (it’s just used during transcoding I think)), nothing is actually copied there at every run.

Still, if symbolic linking $out/share/porn-vault/tmp to /tmp/porn-vault is allowed I think I’d still prefer that approach. I can confirm it works because it was the first approach I tried.
