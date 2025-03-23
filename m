From: "RossComputerGuy" <RossComputerGuy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] util-linux: 2.40.4 -> 2.41
Date: Sun, 23 Mar 2025 03:56:28 +0000
Message-ID: <391562.c2746005399@nixpkgs.nixlore.dev>
In-Reply-To: <391562@nixpkgs.nixlore.dev>
References: <391562@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/391562#issuecomment-2746005399
X-GitHub-Login: RossComputerGuy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```diff
diff --git a/pkgs/by-name/ut/util-linux/package.nix b/pkgs/by-name/ut/util-linux/package.nix
index 8733fc0f1d27..5823947c37dd 100644
--- a/pkgs/by-name/ut/util-linux/package.nix
+++ b/pkgs/by-name/ut/util-linux/package.nix
@@ -67,7 +67,7 @@ stdenv.mkDerivation rec {

   postPatch =
     ''
-      patchShebangs tests/run.sh tools/all_syscalls
+      patchShebangs tests/run.sh tools/all_syscalls tools/all_errnos

       substituteInPlace sys-utils/eject.c \
         --replace "/bin/umount" "$bin/bin/umount"
```
Just needs this and `util-linuxMinimal` will build.
