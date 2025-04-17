From: "Kenichi Kamiya" <kachick1@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pinact: ignore pre-release versions in updateScript
Date: Thu, 17 Apr 2025 10:30:31 +0000
Message-ID: <399436.patch.a2219e5559ab@nixpkgs.nixlore.dev>
In-Reply-To: <399436@nixpkgs.nixlore.dev>
References: <399436@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/399436/commits/a2219e5559ab8626ec607b67e57fb22e3744efa8
X-GitHub-Login: kachick
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For example, v2.1.0-0, v3.0.0-0 and v3.0.4-0 are pre-release versions.
---
 pkgs/by-name/pi/pinact/package.nix | 6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/pi/pinact/package.nix b/pkgs/by-name/pi/pinact/package.nix
index a13b2f069682..64277582f4a5 100644
--- a/pkgs/by-name/pi/pinact/package.nix
+++ b/pkgs/by-name/pi/pinact/package.nix
@@ -34,7 +34,11 @@ buildGoModule {
   versionCheckProgramArg = "version";
 
   passthru = {
-    updateScript = nix-update-script { };
+    updateScript = nix-update-script {
+      extraArgs = [
+        "--version-regex=^v([\\d\\.]+)$"
+      ];
+    };
   };
 
   ldflags = [
