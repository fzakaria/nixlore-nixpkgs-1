From: "Randy Eckenrode" <randy@largeandhighquality.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] darwin.apple_sdk_12_3: propagate CloudKit from CoreData
Date: Wed, 31 Jul 2024 21:19:10 +0000
Message-ID: <331378.patch.50ce305c1618@nixpkgs.nixlore.dev>
In-Reply-To: <331378@nixpkgs.nixlore.dev>
References: <331378@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/331378/commits/50ce305c161818ab9f1320f258e2f8dc0587ad24
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

CoreData depends on CloudKit in the 12.3 SDK.
---
 pkgs/os-specific/darwin/apple-sdk-12.3/frameworks/fixups.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/os-specific/darwin/apple-sdk-12.3/frameworks/fixups.nix b/pkgs/os-specific/darwin/apple-sdk-12.3/frameworks/fixups.nix
index f8b08c1e7222..6068395c4ae2 100644
--- a/pkgs/os-specific/darwin/apple-sdk-12.3/frameworks/fixups.nix
+++ b/pkgs/os-specific/darwin/apple-sdk-12.3/frameworks/fixups.nix
@@ -47,6 +47,9 @@
       CoreAudio = {
         inherit IOKit;
       };
+      CoreData = {
+        inherit CloudKit;
+      };
       CoreFoundation = {
         inherit libobjc;
       };
