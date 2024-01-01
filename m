From: "Jonathan King" <jonathanlking@me.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] p11-kit: fix builds on single-user systems
Date: Mon, 01 Jan 2024 17:10:55 +0000
Message-ID: <278099.patch.a9323a371bf6@nixpkgs.nixlore.dev>
In-Reply-To: <278099@nixpkgs.nixlore.dev>
References: <278099@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/278099/commits/a9323a371bf69b640fd3034a546535b16774bb52
X-GitHub-Login: jonathanlking
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Add back FAKED_MODE environment variable.
This was removed in 3ca33e5ef4f8c3e24013905cf741330c9ace3a6c, which
caused tests to be run (and fail) that were previously skipped.
---
 pkgs/development/libraries/p11-kit/default.nix | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/pkgs/development/libraries/p11-kit/default.nix b/pkgs/development/libraries/p11-kit/default.nix
index 1e01ed4a607a..246c71ddab1d 100644
--- a/pkgs/development/libraries/p11-kit/default.nix
+++ b/pkgs/development/libraries/p11-kit/default.nix
@@ -71,6 +71,13 @@ stdenv.mkDerivation rec {
       --replace 'install_dir: prefix / p11_system_config' "install_dir: '$out/etc/pkcs11'"
   '';
 
+  preCheck = ''
+    # Tests run in fakeroot for non-root users (with Nix single-user install)
+    if [ "$(id -u)" != "0" ]; then
+      export FAKED_MODE=1
+    fi
+  '';
+
   meta = with lib; {
     description = "Library for loading and sharing PKCS#11 modules";
     longDescription = ''
