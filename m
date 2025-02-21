From: "Felix Singer" <felixsinger@posteo.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/6] mumble: Enable nix update script
Date: Fri, 21 Feb 2025 03:15:19 +0000
Message-ID: <383830.patch.a84e073b8b1b@nixpkgs.nixlore.dev>
In-Reply-To: <383830@nixpkgs.nixlore.dev>
References: <383830@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/383830/commits/a84e073b8b1b358f7b28087c91beed1759aa7b62
X-GitHub-Login: felixsinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Felix Singer <felixsinger@posteo.net>
---
 pkgs/applications/networking/mumble/default.nix | 6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

diff --git a/pkgs/applications/networking/mumble/default.nix b/pkgs/applications/networking/mumble/default.nix
index 3205630ce61c..7b104a743cd5 100644
--- a/pkgs/applications/networking/mumble/default.nix
+++ b/pkgs/applications/networking/mumble/default.nix
@@ -22,6 +22,7 @@
   flac,
   libogg,
   libvorbis,
+  nix-update-script,
   stdenv_32bit,
   iceSupport ? true,
   zeroc-ice,
@@ -69,7 +70,10 @@ let
           patchShebangs scripts
         '';
 
-        passthru.tests.connectivity = nixosTests.mumble;
+        passthru = {
+          updateScript = nix-update-script { };
+          tests.connectivity = nixosTests.mumble;
+        };
 
         meta = with lib; {
           description = "Low-latency, high quality voice chat software";
