From: "Emily" <vcs@emily.moe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gawk: fix Darwin build with the macOS 12 SDK
Date: Thu, 24 Apr 2025 11:37:22 +0000
Message-ID: <401413.patch.157c04eed5af@nixpkgs.nixlore.dev>
In-Reply-To: <401413@nixpkgs.nixlore.dev>
References: <401413@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/401413/commits/157c04eed5afe9c51bbde2e3463bc58b3e6d0df2
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/text/gawk/default.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/tools/text/gawk/default.nix b/pkgs/tools/text/gawk/default.nix
index f5647f303e12..3895da0c0344 100644
--- a/pkgs/tools/text/gawk/default.nix
+++ b/pkgs/tools/text/gawk/default.nix
@@ -7,6 +7,7 @@
   texinfo,
   interactive ? false,
   readline,
+  apple-sdk_12,
   autoreconfHook, # no-pma fix
 
   /*
@@ -65,6 +66,11 @@ stdenv.mkDerivation rec {
       readline
     ]
     ++ lib.optionals stdenv.hostPlatform.isDarwin [
+      # Relies on `<spawn.h>` propagating `_NSGetExecutablePath`, which
+      # doesn’t happen in the macOS 11.3 SDK. Upstream is unlikely to
+      # care as it only causes an error when built with a much newer
+      # Clang than shipped with the corresponding version of Xcode.
+      apple-sdk_12
       locale
     ];
 
