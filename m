From: "Mistyttm" <contact@mistyttm.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] dolphin-emu-primehack: fix update script to only get released versions
Date: Sat, 12 Dec 2026 07:47:46 +0000
Message-ID: <601188.patch.7362aaec5a96@nixpkgs.nixlore.dev>
In-Reply-To: <601188@nixpkgs.nixlore.dev>
References: <601188@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601188/commits/7362aaec5a96a75e7fadca13306b787b48ceaa76
X-GitHub-Login: Mistyttm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/do/dolphin-emu/variants/primehack/package.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/by-name/do/dolphin-emu/variants/primehack/package.nix b/pkgs/by-name/do/dolphin-emu/variants/primehack/package.nix
index 6cd1deefa043..f65d4028e1c2 100644
--- a/pkgs/by-name/do/dolphin-emu/variants/primehack/package.nix
+++ b/pkgs/by-name/do/dolphin-emu/variants/primehack/package.nix
@@ -8,6 +8,11 @@ finalAttrs: {
   pname = "dolphin-emu-primehack";
   version = "1.0.9";
 
+  updateScriptArgs = [
+    "--version-regex"
+    "^(1\\.[0-9]+\\.[0-9]+[a-z]?)$"
+  ];
+
   src = fetchDolphinSrc {
     owner = "shiiion";
     repo = "dolphin";
