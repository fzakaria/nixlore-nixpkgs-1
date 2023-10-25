From: "uninsane" <uninsane@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gvfs: support cross compilation
Date: Wed, 25 Oct 2023 03:37:49 +0000
Message-ID: <263175.rc1371100471@nixpkgs.nixlore.dev>
In-Reply-To: <263175.rc1370837979@nixpkgs.nixlore.dev>
References: <263175@nixpkgs.nixlore.dev> <263175.rc1370837979@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/263175#discussion_r1371100471
X-GitHub-Login: uninsane
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/gvfs/default.nix b/pkgs/development/libraries/gvfs/default.nix
> @@ -52,21 +52,16 @@ stdenv.mkDerivation rec {
> [...]
>      chmod +x meson_post_install.py
>      patchShebangs meson_post_install.py
>      patchShebangs test test-driver
> +
> +    # Hardcode the ssh path again, but in a way which works for cross compilation.
> +    # https://gitlab.gnome.org/GNOME/gvfs/-/issues/465
> +    substituteInPlace daemon/meson.build \
> +      --replace '-DSSH_PROGRAM="ssh"' '-DSSH_PROGRAM="${lib.getBin openssh}/bin/ssh"'

shouldn't be necessary:
```
if enable_sftp
  ssh = find_program('ssh', required: false)
  assert(ssh.found(), 'SFTP backend requested but a ssh client is required')
endif
```

this part of the patch was just a safeguard/diagnostic AFAICT. nothing else in any of the build files references that `ssh` variable (nor does any file in the repo reference the bare `"ssh"`, everything does properly go through `SSH_PROGRAM`)
