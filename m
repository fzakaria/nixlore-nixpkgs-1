From: "paparodeo" <paparodeo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gitstatus: fix build with GCC14 and on darwin
Date: Thu, 26 Dec 2024 03:23:58 +0000
Message-ID: <368183.rc1897590638@nixpkgs.nixlore.dev>
In-Reply-To: <368183.rc1897501763@nixpkgs.nixlore.dev>
References: <368183@nixpkgs.nixlore.dev> <368183.rc1897501763@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/368183#discussion_r1897590638
X-GitHub-Login: paparodeo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gi/gitstatus/package.nix b/pkgs/by-name/gi/gitstatus/package.nix
> @@ -72,7 +80,9 @@ stdenv.mkDerivation rec {
>      git
>      zsh
>    ];
> -  doInstallCheck = true;
> +  # On darwin:
> +  # "zsh compinit: insecure directories, run compaudit for list."
> +  doInstallCheck = stdenv.hostPlatform.isLinux;

yup. with sandbox disabled `/etc/{zshenv,zshrc}` will get sourced if they exist
```
$ nix-build -E 'with import <nixpkgs>{}; runCommand "test" { nativeBuildInputs = [ zsh ]; } "zsh -o SOURCE_TRACE -i -c exit; exit 1"'
this derivation will be built:
  /nix/store/q5pcpipj51cw6g0vmjiznbys13xb91d1-test.drv
building '/nix/store/q5pcpipj51cw6g0vmjiznbys13xb91d1-test.drv'...
+/nix/store/v4l4c5spjykdl678rd7l69sxwxk09r5n-zsh-5.9/etc/zshenv:1> <sourcetrace>
+/etc/zshenv:1> <sourcetrace>
+/nix/store/v4l4c5spjykdl678rd7l69sxwxk09r5n-zsh-5.9/share/zsh/5.9/scripts/newuser:1> <sourcetrace>
+/etc/zshrc:1> <sourcetrace>
/etc/zshrc:7: command not found: locale
+/nix/var/nix/profiles/default/etc/profile.d/nix-daemon.sh:1> <sourcetrace>
```
adding `-d` limits it to but `/etc/zshenv` will always get sourced when run outside of the sandbox
```
building '/nix/store/hfjnkczbds487zwp6dk9zf75md2f9isl-test.drv'...
+/nix/store/v4l4c5spjykdl678rd7l69sxwxk09r5n-zsh-5.9/etc/zshenv:1> <sourcetrace>
+/etc/zshenv:1> <sourcetrace>
+/nix/store/v4l4c5spjykdl678rd7l69sxwxk09r5n-zsh-5.9/share/zsh/5.9/scripts/newuser:1> <sourcetrace>
```
so perhaps you have a `zshenv` or `zshrc` which is causing the issue? I don't think this test should get disabled as it should run on hydra.
