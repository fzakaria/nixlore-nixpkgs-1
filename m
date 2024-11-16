From: "Lan Tian" <xuyh0120@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] baidupcs-go: remove readonly config file generated during version check phase
Date: Sat, 16 Nov 2024 03:55:29 +0000
Message-ID: <356348.patch.810fd2d1b8d7@nixpkgs.nixlore.dev>
In-Reply-To: <356348@nixpkgs.nixlore.dev>
References: <356348@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/356348/commits/810fd2d1b8d71fe8175ce4eb60797115a53b4428
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 24f7069f46fa654d2c984010906d27c25c001deb)
---
 pkgs/by-name/ba/baidupcs-go/package.nix | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/pkgs/by-name/ba/baidupcs-go/package.nix b/pkgs/by-name/ba/baidupcs-go/package.nix
index 42ef4255d7c0..fbd1861e7c50 100644
--- a/pkgs/by-name/ba/baidupcs-go/package.nix
+++ b/pkgs/by-name/ba/baidupcs-go/package.nix
@@ -27,6 +27,14 @@ buildGo122Module rec {
   doInstallCheck = true;
   versionCheckProgram = "${placeholder "out"}/bin/${meta.mainProgram}";
 
+  postInstall = ''
+    rm -f $out/bin/AndroidNDKBuild
+  '';
+
+  postVersionCheck = ''
+    rm -f $out/bin/pcs_config.json
+  '';
+
   meta = {
     mainProgram = "BaiduPCS-Go";
     maintainers = with lib.maintainers; [ xddxdd ];
