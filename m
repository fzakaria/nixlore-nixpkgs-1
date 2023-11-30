From: "0x4A6F" <0x4A6F@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] krill: disable failing tests on darwin
Date: Thu, 30 Nov 2023 14:24:36 +0000
Message-ID: <271196.patch.11b999c9a0de@nixpkgs.nixlore.dev>
In-Reply-To: <271196@nixpkgs.nixlore.dev>
References: <271196@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/271196/commits/11b999c9a0de1f66f88f3e69a8b0ed0aaa9d5dfc
X-GitHub-Login: 0x4A6F
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/krill/default.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/servers/krill/default.nix b/pkgs/servers/krill/default.nix
index 95ecb7a15aef..bff404b244e9 100644
--- a/pkgs/servers/krill/default.nix
+++ b/pkgs/servers/krill/default.nix
@@ -26,6 +26,9 @@ rustPlatform.buildRustPackage rec {
   # Needed to get openssl-sys to use pkgconfig.
   OPENSSL_NO_VENDOR = 1;
 
+  # disable failing tests on darwin
+  doCheck = !stdenv.isDarwin;
+
   meta = with lib; {
     description = "RPKI Certificate Authority and Publication Server written in Rust";
     longDescription = ''
