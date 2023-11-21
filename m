From: "Jan Tojnar" <jtojnar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 21/34] openconnect: Fix build with libxml2 2.12
Date: Tue, 21 Nov 2023 21:30:32 +0000
Message-ID: <269060.patch.51cc8fab4f6e@nixpkgs.nixlore.dev>
In-Reply-To: <269060@nixpkgs.nixlore.dev>
References: <269060@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/269060/commits/51cc8fab4f6eb612ed577a66d1d6d4c673b1dbfe
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/networking/openconnect/common.nix | 10 ++++++++++
 1 file changed, 10 insertions(+)

diff --git a/pkgs/tools/networking/openconnect/common.nix b/pkgs/tools/networking/openconnect/common.nix
index e35c8d71cce9..d6b8b86e331b 100644
--- a/pkgs/tools/networking/openconnect/common.nix
+++ b/pkgs/tools/networking/openconnect/common.nix
@@ -4,6 +4,7 @@
 
 { lib
 , stdenv
+, fetchpatch
 , pkg-config
 , gnutls
 , p11-kit
@@ -24,6 +25,15 @@ stdenv.mkDerivation rec {
   pname = "openconnect";
   inherit version src;
 
+  patches = [
+    # Fix build with libxml 2.12.
+    # https://gitlab.com/openconnect/openconnect/-/merge_requests/505
+    (fetchpatch {
+      url = "https://gitlab.com/openconnect/openconnect/-/commit/06af9454c29b3aff53aede30cfb15071be4ddc14.patch";
+      hash = "sha256-lPTgfj6b9Jv1P/Cs88PbDd0m0kSqG5Uce+5ea9vyDzQ=";
+    })
+  ];
+
   outputs = [ "out" "dev" ];
 
   configureFlags = [
