From: "ElvishJerricco" <ElvishJerricco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] systemd: 254.6 -> 255.2
Date: Mon, 20 Nov 2023 00:15:02 +0000
Message-ID: <265951.rc1398526796@nixpkgs.nixlore.dev>
In-Reply-To: <265951.rc1398524172@nixpkgs.nixlore.dev>
References: <265951@nixpkgs.nixlore.dev> <265951.rc1398524172@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/265951#discussion_r1398526796
X-GitHub-Login: ElvishJerricco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/pipewire/default.nix b/pkgs/development/libraries/pipewire/default.nix
> @@ -189,6 +189,7 @@ let
>        "-Dsdl2=disabled" # required only to build examples, causes dependency loop
>        "-Drlimits-install=false" # installs to /etc, we won't use this anyway
>        "-Dcompress-offload=enabled"
> +      "-Dsystemd-system-unit-dir=${placeholder "out"}/lib/systemd"

Yes, we were discussing this on matrix today. Ideally, we would fix every package in the world to handle this correctly, instead of in the flawed way they do it now with `root(_)prefix`. But it's simpler to just make systemd do things the weird bad way:

```diff
diff --git a/src/core/systemd.pc.in b/src/core/systemd.pc.in
index 6cca2fad9a..8e39c5247e 100644
--- a/src/core/systemd.pc.in
+++ b/src/core/systemd.pc.in
@@ -11,9 +11,9 @@
 # considered deprecated (though there is no plan to remove them). New names
 # shall have underscores.
 
-prefix={{PREFIX_NOSLASH}}
-root_prefix=${prefix}
-rootprefix=${prefix}
+root_prefix={{PREFIX_NOSLASH}}
+rootprefix=${root_prefix}
+prefix=${rootprefix}
 sysconf_dir={{SYSCONF_DIR}}
 sysconfdir=${sysconf_dir}
```

This patch seems to be fixing builds for me, though it's really hard to test because my personal hydra is really unhappy doing world-rebuilds like this and I'm finding all sorts of nondeterministic build failures that are getting in the way of testing that this actually works -_-
