From: "seth" <getchoo@tuta.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/5] ntpd-rs: add updateScript
Date: Mon, 15 Jul 2024 17:58:18 +0000
Message-ID: <327441.patch.94743533ea90@nixpkgs.nixlore.dev>
In-Reply-To: <327441@nixpkgs.nixlore.dev>
References: <327441@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/327441/commits/94743533ea90dbb2abf9bf0c7691538125801d89
X-GitHub-Login: getchoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/nt/ntpd-rs/package.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/by-name/nt/ntpd-rs/package.nix b/pkgs/by-name/nt/ntpd-rs/package.nix
index f2e0a8299ec3..780eb2c0877d 100644
--- a/pkgs/by-name/nt/ntpd-rs/package.nix
+++ b/pkgs/by-name/nt/ntpd-rs/package.nix
@@ -8,6 +8,7 @@
   darwin,
   pandoc,
   nixosTests,
+  nix-update-script,
   testers,
 }:
 
@@ -62,6 +63,8 @@ rustPlatform.buildRustPackage rec {
         inherit version;
       };
     };
+
+    updateScript = nix-update-script { };
   };
 
   meta = {
