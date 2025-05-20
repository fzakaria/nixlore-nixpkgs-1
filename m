From: "Emily" <vcs@emily.moe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/8] fetchurl: use working mirror for OSDN
Date: Tue, 20 May 2025 15:59:15 +0000
Message-ID: <409110.patch.554ce83697e6@nixpkgs.nixlore.dev>
In-Reply-To: <409110@nixpkgs.nixlore.dev>
References: <409110@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/409110/commits/554ce83697e606b9f28a9d2fe31b45af1698330c
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/build-support/fetchurl/mirrors.nix | 9 ++++-----
 1 file changed, 4 insertions(+), 5 deletions(-)

diff --git a/pkgs/build-support/fetchurl/mirrors.nix b/pkgs/build-support/fetchurl/mirrors.nix
index 764d9af710b3..b0c8559d26e3 100644
--- a/pkgs/build-support/fetchurl/mirrors.nix
+++ b/pkgs/build-support/fetchurl/mirrors.nix
@@ -144,11 +144,10 @@
 
   # OSDN (formerly SourceForge.jp)
   osdn = [
-    "https://osdn.dl.osdn.jp/"
-    "https://osdn.mirror.constant.com/"
-    "https://mirrors.gigenet.com/OSDN/"
-    "https://osdn.dl.sourceforge.jp/"
-    "https://jaist.dl.sourceforge.jp/"
+    # The official servers are dead; packages should be moved off
+    # or considered for dropping, but mirrors.dotsrc.org seems to
+    # work for now.
+    "https://mirrors.dotsrc.org/osdn/"
   ];
 
   # Qt
