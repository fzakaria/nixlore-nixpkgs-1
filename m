From: "Jens Getreu" <getreu@web.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tpnote: add manpage
Date: Sun, 09 Jun 2024 07:46:42 +0000
Message-ID: <318465.patch.1109db26e10d@nixpkgs.nixlore.dev>
In-Reply-To: <318465@nixpkgs.nixlore.dev>
References: <318465@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/318465/commits/1109db26e10decb8f3aad8bc2b7888c6a7c4ee71
X-GitHub-Login: getreu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/tp/tpnote/package.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/by-name/tp/tpnote/package.nix b/pkgs/by-name/tp/tpnote/package.nix
index 267b9766abdb..1f3410a9e14a 100644
--- a/pkgs/by-name/tp/tpnote/package.nix
+++ b/pkgs/by-name/tp/tpnote/package.nix
@@ -39,6 +39,10 @@ rustPlatform.buildRustPackage rec {
      SystemConfiguration
   ]);
 
+  postInstall = ''
+    installManPage docs/build/man/man1/tpnote.1
+  '';
+
   RUSTONIG_SYSTEM_LIBONIG = true;
 
   passthru.tests.version = testers.testVersion { package = tpnote; };
