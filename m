From: "hacker1024" <hacker1024@users.sourceforge.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 19/32] buildDartApplication: Declare dependency sources as build inputs
Date: Wed, 25 Oct 2023 13:49:41 +0000
Message-ID: <263345.patch.48bf6da95540@nixpkgs.nixlore.dev>
In-Reply-To: <263345@nixpkgs.nixlore.dev>
References: <263345@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/263345/commits/48bf6da95540a48ad920643d3c4c43045e748a91
X-GitHub-Login: hacker1024
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/build-support/dart/build-dart-application/default.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/build-support/dart/build-dart-application/default.nix b/pkgs/build-support/dart/build-dart-application/default.nix
index 037e6d6ab916..f0f5a1205f70 100644
--- a/pkgs/build-support/dart/build-dart-application/default.nix
+++ b/pkgs/build-support/dart/build-dart-application/default.nix
@@ -112,6 +112,10 @@ let
       darwin.sigtool
     ];
 
+    buildInputs =
+      # Ensure that we inherit the propagated build inputs from the dependencies.
+      builtins.attrValues pubspecLockData.dependencySources;
+
     preConfigure = args.preConfigure or "" + ''
       ln -sf "$pubspecLockFilePath" pubspec.lock
     '';
