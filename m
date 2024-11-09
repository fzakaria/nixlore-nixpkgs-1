From: "Person1873" <87143469+Person1873@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 07/11] Add meta data to package.nix
Date: Sat, 09 Nov 2024 07:44:12 +0000
Message-ID: <354700.patch.d1f1d7110dc9@nixpkgs.nixlore.dev>
In-Reply-To: <354700@nixpkgs.nixlore.dev>
References: <354700@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354700/commits/d1f1d7110dc9afebce347a75de0bfd1864c9478c
X-GitHub-Login: Person1873
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

added missing meta info for package
---
 pkgs/by-name/dw/dwlmsg/package.nix | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/pkgs/by-name/dw/dwlmsg/package.nix b/pkgs/by-name/dw/dwlmsg/package.nix
index c5e91d7bbb4a..24c72a125f23 100644
--- a/pkgs/by-name/dw/dwlmsg/package.nix
+++ b/pkgs/by-name/dw/dwlmsg/package.nix
@@ -39,4 +39,13 @@ stdenv.mkDerivation (finalAttrs: {
   # required for whitespaces in makeFlags
   __structuredAttrs = true;
 
+  meta = with lib; {
+    description = "A CLI tool for IPC communications with DWL window manager";
+    longDescription = "This tool allows for scripting of window manager features in DWL, It relies on the IPC patch for DWL";
+    homepage = "https://codeberg.org/notchoc/dwlmsg";
+    license = licenses.gpl3Plus;
+    maintainers = with maintainers; [ notchoc ];
+    platforms = platforms.all;
+  };
+
 })
