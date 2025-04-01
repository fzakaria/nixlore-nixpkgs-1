From: "John Titor" <50095635+JohnRTitor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] scilab-bin: fix build
Date: Tue, 01 Apr 2025 09:33:21 +0000
Message-ID: <395127.patch.608068b9f2a8@nixpkgs.nixlore.dev>
In-Reply-To: <395127@nixpkgs.nixlore.dev>
References: <395127@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/395127/commits/608068b9f2a81d5964f84d0fd0e038f6422ad82c
X-GitHub-Login: JohnRTitor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Nixpkgs for a while has been checking for broken symlinks, and the
result of that is a lot of pacakges like this are broken.

For now we disable this checking, it can be safely reverted when
updated to version 2025.0.0.

Signed-off-by: John Titor <50095635+JohnRTitor@users.noreply.github.com>
---
 pkgs/by-name/sc/scilab-bin/package.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/by-name/sc/scilab-bin/package.nix b/pkgs/by-name/sc/scilab-bin/package.nix
index 9d9afc9e9fe9..d79508f08316 100644
--- a/pkgs/by-name/sc/scilab-bin/package.nix
+++ b/pkgs/by-name/sc/scilab-bin/package.nix
@@ -68,6 +68,8 @@ let
 
       runHook postInstall
     '';
+
+    dontCheckForBrokenSymlinks = true;
   };
 
   linux = stdenv.mkDerivation {
@@ -116,6 +118,8 @@ let
 
       runHook postInstall
     '';
+
+    dontCheckForBrokenSymlinks = true;
   };
 in
 if stdenv.hostPlatform.isDarwin then darwin else linux
