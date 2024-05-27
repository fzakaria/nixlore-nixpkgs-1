From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_Update_request:_gnome.pomodoro_0.24.1_=E2=86=92_0.25.1?=
Date: Mon, 27 May 2024 07:58:23 +0000
Message-ID: <314999.c2132876878@nixpkgs.nixlore.dev>
In-Reply-To: <314999@nixpkgs.nixlore.dev>
References: <314999@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/314999#issuecomment-2132876878
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On FHS dustros, package manager typically recompiles global
`/usr/share/glib-2.0/schemas/gschemas.compiled` file on installation. Since
we want Nix packages to work without installation, we compile the file for
each package during package build. But to avoid multiple packagesʼ schenas
colliding when added to `buildEnv` created symlink tree, we use different
directory per package (path contains derivation name). The purpose of the
patch is to facilitate this.

Normally, the move is handled automatically by `glib`ʼs setup hook in
`postInstall`, but since the project hardcodes the schema path and knows
nothing about our convention, we need to patch it (we do that in the
`meson.build` part of the patch).

Changing the install directory in `data/meson.build` is not strictly
necessary, as the aforementioned `glib` setup hook can handle that later.
In fact, it should be removed since the `meson.post_install()` function
that replaces the script does not support our convention either.

On Mon, 27 May 2024, 06:04 Herschenglime, ***@***.***> wrote:

> It does indeed seem like the meson-post-install.sh script was removed in
> this commit:
> ***@***.***
> <https://github.com/gnome-pomodoro/gnome-pomodoro/commit/ce4b085006dda342db9a563302f8ffdafb569f95>
>
> I'll try to modify the patch accordingly so it doesn't try to edit a
> non-existent file and make a PR if it works. If it doesn't though, I think
> I'd need some guidance as I'm not entirely sure of the reasons behind the
> changes in the patch.
>
> —
> Reply to this email directly, view it on GitHub
> <https://github.com/NixOS/nixpkgs/issues/314999#issuecomment-2132600850>,
> or unsubscribe
> <https://github.com/notifications/unsubscribe-auth/AAFMEY4UPHXCTN5EVY2632TZEKWDRAVCNFSM6AAAAABIKNCZUOVHI2DSMVQWIX3LMV43OSLTON2WKQ3PNVWWK3TUHMZDCMZSGYYDAOBVGA>
> .
> You are receiving this because you were mentioned.Message ID:
> ***@***.***>
>
