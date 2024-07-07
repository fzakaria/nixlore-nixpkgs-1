From: "Christoph Heiss" <christoph@c8h4.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/5] codeberg-pages: add nix-update-script
Date: Sun, 07 Jul 2024 16:05:14 +0000
Message-ID: <325298.patch.e6123abaf7cd@nixpkgs.nixlore.dev>
In-Reply-To: <325298@nixpkgs.nixlore.dev>
References: <325298@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/325298/commits/e6123abaf7cd08594a14a5d550f6c2608f767f43
X-GitHub-Login: christoph-heiss
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Christoph Heiss <christoph@c8h4.io>
---
 .../tools/continuous-integration/codeberg-pages/default.nix   | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/tools/continuous-integration/codeberg-pages/default.nix b/pkgs/development/tools/continuous-integration/codeberg-pages/default.nix
index 55935866f6bb..7ed33a5855f1 100644
--- a/pkgs/development/tools/continuous-integration/codeberg-pages/default.nix
+++ b/pkgs/development/tools/continuous-integration/codeberg-pages/default.nix
@@ -1,4 +1,4 @@
-{ lib, fetchFromGitea, buildGoModule }:
+{ lib, fetchFromGitea, buildGoModule, nix-update-script }:
 
 buildGoModule rec {
   pname = "codeberg-pages";
@@ -23,6 +23,8 @@ buildGoModule rec {
 
   tags = [ "sqlite" "sqlite_unlock_notify" "netgo" ];
 
+  passthru.updateScript = nix-update-script {};
+
   meta = with lib; {
     mainProgram = "codeberg-pages";
     maintainers = with maintainers; [ laurent-f1z1 ];
