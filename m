From: "Lan Tian" <xuyh0120@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] baidupcs-go: remove readonly config file generated during version check phase
Date: Sat, 16 Nov 2024 02:55:52 +0000
Message-ID: <356334.patch.24f7069f46fa@nixpkgs.nixlore.dev>
In-Reply-To: <356334@nixpkgs.nixlore.dev>
References: <356334@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/356334/commits/24f7069f46fa654d2c984010906d27c25c001deb
X-GitHub-Login: xddxdd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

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
