From: "K900" <me@0upti.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/tests/installer: fix eval
Date: Mon, 19 May 2025 08:47:27 +0000
Message-ID: <408649.patch.c87615a31913@nixpkgs.nixlore.dev>
In-Reply-To: <408649@nixpkgs.nixlore.dev>
References: <408649@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/408649/commits/c87615a31913f97cb901c470c669a76d3966dac1
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/tests/installer.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/tests/installer.nix b/nixos/tests/installer.nix
index 30496a51e171..6c7b97d055bc 100644
--- a/nixos/tests/installer.nix
+++ b/nixos/tests/installer.nix
@@ -651,7 +651,7 @@ let
         # put global maintainers here, individuals go into makeInstallerTest fkt call
         maintainers = (meta.maintainers or [ ]);
         # non-EFI tests can only run on x86
-        platforms = lib.mkIf (!isEfi) [
+        platforms = mkIf (!isEfi) [
           "x86_64-linux"
           "x86_64-darwin"
           "i686-linux"
