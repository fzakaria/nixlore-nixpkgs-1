From: "winterqt" <winterqt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/tests/installer: fix eval
Date: Mon, 19 May 2025 16:01:10 +0000
Message-ID: <408649.c2891544031@nixpkgs.nixlore.dev>
In-Reply-To: <408649@nixpkgs.nixlore.dev>
References: <408649@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/408649#issuecomment-2891544031
X-GitHub-Login: winterqt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ugh, sorry. I had this change before I pushed but I forgot to amend the commit:
```diff
diff --git a/nixos/tests/installer.nix b/nixos/tests/installer.nix
index 30496a51e1..6c7b97d055 100644
--- a/nixos/tests/installer.nix
+++ b/nixos/tests/installer.nix
@@ -651,7 +651,7 @@
         # put global maintainers here, individuals go into makeInstallerTest fkt call
         maintainers = (meta.maintainers or [ ]);
         # non-EFI tests can only run on x86
-        platforms = lib.mkIf (!isEfi) [
+        platforms = mkIf (!isEfi) [
           "x86_64-linux"
           "x86_64-darwin"
           "i686-linux"
```
