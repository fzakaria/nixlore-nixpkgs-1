From: "dramforever" <dramforever@live.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] golly: Use wrapGAppsHook
Date: Thu, 20 Feb 2025 07:53:18 +0000
Message-ID: <383586.patch.2f097c0224c3@nixpkgs.nixlore.dev>
In-Reply-To: <383586@nixpkgs.nixlore.dev>
References: <383586@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/383586/commits/2f097c0224c3ae77802f51059f03bd768788490e
X-GitHub-Login: dramforever
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/science/misc/golly/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/applications/science/misc/golly/default.nix b/pkgs/applications/science/misc/golly/default.nix
index ac8d7fa4ea33..81952f1c2ff2 100644
--- a/pkgs/applications/science/misc/golly/default.nix
+++ b/pkgs/applications/science/misc/golly/default.nix
@@ -2,6 +2,7 @@
   lib,
   stdenv,
   fetchurl,
+  wrapGAppsHook3,
   wxGTK,
   python3,
   zlib,
@@ -31,6 +32,7 @@ stdenv.mkDerivation rec {
 
   nativeBuildInputs = [
     (python3.withPackages (ps: [ ps.setuptools ]))
+    wrapGAppsHook3
   ];
 
   setSourceRoot = ''
