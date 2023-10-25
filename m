From: "hacker1024" <hacker1024@users.sourceforge.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 23/32] buildDartApplication: Move package sources to nativeBuildInputs
Date: Wed, 25 Oct 2023 13:49:45 +0000
Message-ID: <263345.patch.1ae96d070420@nixpkgs.nixlore.dev>
In-Reply-To: <263345@nixpkgs.nixlore.dev>
References: <263345@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/263345/commits/1ae96d070420e87b8c23ccd60990eb4a061d62f4
X-GitHub-Login: hacker1024
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

They are only needed at build time, after all.
---
 pkgs/build-support/dart/build-dart-application/default.nix | 4 +---
 1 file changed, 1 insertion(+), 3 deletions(-)

diff --git a/pkgs/build-support/dart/build-dart-application/default.nix b/pkgs/build-support/dart/build-dart-application/default.nix
index f0f5a1205f70..6ddd4a07d992 100644
--- a/pkgs/build-support/dart/build-dart-application/default.nix
+++ b/pkgs/build-support/dart/build-dart-application/default.nix
@@ -110,9 +110,7 @@ let
       jq
     ] ++ lib.optionals stdenv.isDarwin [
       darwin.sigtool
-    ];
-
-    buildInputs =
+    ] ++
       # Ensure that we inherit the propagated build inputs from the dependencies.
       builtins.attrValues pubspecLockData.dependencySources;
 
