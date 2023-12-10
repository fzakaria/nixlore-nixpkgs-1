From: "Weijia Wang" <9713184+wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] cxxtools: hardcode TZDIR
Date: Sun, 10 Dec 2023 23:42:50 +0000
Message-ID: <273440.patch.a83d30ff4db6@nixpkgs.nixlore.dev>
In-Reply-To: <273440@nixpkgs.nixlore.dev>
References: <273440@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/273440/commits/a83d30ff4db69823f86a23cf8afa6f5852079f43
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/cxxtools/default.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/development/libraries/cxxtools/default.nix b/pkgs/development/libraries/cxxtools/default.nix
index 624594e588bb..8682c8ba8196 100644
--- a/pkgs/development/libraries/cxxtools/default.nix
+++ b/pkgs/development/libraries/cxxtools/default.nix
@@ -2,6 +2,7 @@
 , stdenv
 , fetchFromGitHub
 , fetchpatch
+, tzdata
 , autoreconfHook
 , openssl
 }:
@@ -28,6 +29,11 @@ stdenv.mkDerivation rec {
     })
   ];
 
+  postPatch = ''
+    substituteInPlace src/tz.cpp \
+      --replace '::getenv("TZDIR")' '"${tzdata}/share/zoneinfo"'
+  '';
+
   nativeBuildInputs = [
     autoreconfHook
   ];
