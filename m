From: "Emery Hemingway" <emery@slow.janky.email>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] stubby: add enableStubOnly (ENABLE_STUB_ONLY) option
Date: Wed, 18 Dec 2024 04:30:11 +0000
Message-ID: <366065.patch.06b2fdfa6ad9@nixpkgs.nixlore.dev>
In-Reply-To: <366065@nixpkgs.nixlore.dev>
References: <366065@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/366065/commits/06b2fdfa6ad99ac35a4892be01a0e6eac2d496dc
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ge/getdns/package.nix | 7 +++++--
 1 file changed, 5 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ge/getdns/package.nix b/pkgs/by-name/ge/getdns/package.nix
index f811b534a535..977933b092d0 100644
--- a/pkgs/by-name/ge/getdns/package.nix
+++ b/pkgs/by-name/ge/getdns/package.nix
@@ -8,6 +8,8 @@
   openssl,
   unbound,
   yq,
+
+  enableStubOnly ? false,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
@@ -34,8 +36,9 @@ stdenv.mkDerivation (finalAttrs: {
   buildInputs = [
     libidn2
     openssl
-    unbound
-  ];
+  ] ++ lib.optional (!enableStubOnly) unbound;
+
+  cmakeFlags = [ (lib.strings.cmakeBool "ENABLE_STUB_ONLY" enableStubOnly) ];
 
   # https://github.com/getdnsapi/getdns/issues/517
   postPatch = ''
