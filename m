From: "astro" <astro@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] systemd: 255.9 -> 256.2
Date: Wed, 26 Jun 2024 13:47:56 +0000
Message-ID: <307068.rc1654886945@nixpkgs.nixlore.dev>
In-Reply-To: <307068.rc1648366987@nixpkgs.nixlore.dev>
References: <307068@nixpkgs.nixlore.dev> <307068.rc1648366987@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/307068#discussion_r1654886945
X-GitHub-Login: astro
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/systemd/default.nix b/pkgs/os-specific/linux/systemd/default.nix
> @@ -543,6 +552,11 @@ stdenv.mkDerivation (finalAttrs: {
>      (lib.mesonOption "mount-path" "${lib.getOutput "mount" util-linux}/bin/mount")
>      (lib.mesonOption "umount-path" "${lib.getOutput "mount" util-linux}/bin/umount")
>  
> +    # SSH
> +    # Disabled for now until someone makes this work.
> +    (lib.mesonOption "sshconfdir" "no")
> +    (lib.mesonOption "sshdconfdir" "no")

You can have the files with a small patch but I am not sure that they make sense without the accompanying VM setup. They ought to be linked into the system's /etc.

```patch
diff --git pkgs/os-specific/linux/systemd/default.nix pkgs/os-specific/linux/systemd/default.nix
index 09739968e55d..60be69acb602 100644
--- pkgs/os-specific/linux/systemd/default.nix
+++ pkgs/os-specific/linux/systemd/default.nix
@@ -554,8 +554,8 @@ stdenv.mkDerivation (finalAttrs: {

     # SSH
     # Disabled for now until someone makes this work.
-    (lib.mesonOption "sshconfdir" "no")
-    (lib.mesonOption "sshdconfdir" "no")
+    (lib.mesonOption "sshconfdir" "${placeholder "out"}/etc/ssh")
+    (lib.mesonOption "sshdconfdir" "${placeholder "out"}/etc/ssh")

```
