From: "ghpzin" <ghpzin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qrq: init at 0.3.5
Date: Sun, 06 Oct 2024 11:46:27 +0000
Message-ID: <345123.c2395407812@nixpkgs.nixlore.dev>
In-Reply-To: <345123@nixpkgs.nixlore.dev>
References: <345123@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/345123#issuecomment-2395407812
X-GitHub-Login: ghpzin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Build on Hydra failed, looking at ofborg results it failed the same way:
https://hydra.nixos.org/job/nixos/trunk-combined/nixpkgs.qrq.x86_64-linux
https://hydra.nixos.org/build/274337023
```text
Running phase: unpackPhase
unpacking source archive /nix/store/wvpy8nmhz7f840qww6kmlbbsinr58nir-source
source root is source
Running phase: patchPhase
Running phase: updateAutotoolsGnuConfigScriptsPhase
Running phase: configurePhase
no configure script, doing nothing
Running phase: buildPhase
build flags: SHELL=/nix/store/izpf49b74i15pcr9708s3xdwyqs4jxwl-bash-5.2p32/bin/bash BUILD_INFO=nix DESTDIR=/nix/store/0f5bmv1vh1a426v563vhjwwy1p1sq7ym-qrq-0.3.5
make: *** No targets specified and no makefile found.  Stop.
```
It probably needs something to specify that `Makefile` is in `src` subdir and build from it.
This makes it build, thought there might be a better way I am not aware of:
```diff
diff --git a/pkgs/by-name/qr/qrq/package.nix b/pkgs/by-name/qr/qrq/package.nix
index 47113716ab..e4b50309ec 100644
--- a/pkgs/by-name/qr/qrq/package.nix
+++ b/pkgs/by-name/qr/qrq/package.nix
@@ -22,6 +22,8 @@
     pulseaudio
   ];

+  preBuild = "cd src";
+
   makeFlags = [
     "BUILD_INFO=nix"
     "DESTDIR=${builtins.placeholder "out"}"
```
