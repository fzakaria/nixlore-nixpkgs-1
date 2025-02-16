From: "Alyssa Ross" <hi@alyssa.is>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] malcontent: tighten platforms
Date: Sun, 16 Feb 2025 17:34:33 +0000
Message-ID: <382627.patch.6416fc5865df@nixpkgs.nixlore.dev>
In-Reply-To: <382627@nixpkgs.nixlore.dev>
References: <382627@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/382627/commits/6416fc5865df4fc42534c46a8519955f296aa082
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

malcontent is tied to polkit, so it'll always only work on a subset of
the platforms that polkit does.  Being exact about this in the
metadata means that we can conditionally enable malcontent in
dependent packages based on whether polkit is available.
---
 pkgs/development/libraries/malcontent/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/libraries/malcontent/default.nix b/pkgs/development/libraries/malcontent/default.nix
index faa48dda2739..3f5270ce75a4 100644
--- a/pkgs/development/libraries/malcontent/default.nix
+++ b/pkgs/development/libraries/malcontent/default.nix
@@ -101,6 +101,6 @@ stdenv.mkDerivation rec {
     homepage = "https://gitlab.freedesktop.org/pwithnall/malcontent";
     license = licenses.lgpl21Plus;
     maintainers = with maintainers; [ jtojnar ];
-    platforms = platforms.unix;
+    inherit (polkit.meta) platforms badPlatforms;
   };
 }
