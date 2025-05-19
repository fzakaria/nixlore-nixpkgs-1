From: "K900" <me@0upti.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/tests/installer: fix eval
Date: Mon, 19 May 2025 08:48:31 +0000
Message-ID: <408650.patch.16f669780b8d@nixpkgs.nixlore.dev>
In-Reply-To: <408650@nixpkgs.nixlore.dev>
References: <408650@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/408650/commits/16f669780b8dc41a43f04d56a4abc642908e9cd2
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit c87615a31913f97cb901c470c669a76d3966dac1)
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
