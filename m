From: "D3vil0p3r" <vozaanthony@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] dmitry: add darwin support
Date: Sun, 18 Feb 2024 16:31:09 +0000
Message-ID: <289777.patch.4c8e10ae3fca@nixpkgs.nixlore.dev>
In-Reply-To: <289777@nixpkgs.nixlore.dev>
References: <289777@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/289777/commits/4c8e10ae3fca3286139f629e5b00122b4380804d
X-GitHub-Login: D3vil0p3r
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/dm/dmitry/package.nix | 6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/dm/dmitry/package.nix b/pkgs/by-name/dm/dmitry/package.nix
index 49e986db03e5..f981eb902180 100644
--- a/pkgs/by-name/dm/dmitry/package.nix
+++ b/pkgs/by-name/dm/dmitry/package.nix
@@ -19,12 +19,16 @@ stdenv.mkDerivation {
 
   env.NIX_CFLAGS_COMPILE = toString [ "-fcommon" ];
 
+  makeFlags = [
+    "CC=cc"
+  ];
+
   meta = with lib; {
     description = "Deepmagic Information Gathering Tool";
     mainProgram = "dmitry";
     homepage = "https://github.com/jaygreig86/dmitry";
     maintainers = with maintainers; [ d3vil0p3r ];
-    platforms = platforms.linux;
+    platforms = platforms.unix;
     license = licenses.gpl2Plus;
   };
 }
