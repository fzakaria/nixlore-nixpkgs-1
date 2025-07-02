From: "Sebastian Kowalak" <skowalak@phoenixcontact-sb.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] paisa: add nixos-tests
Date: Wed, 02 Jul 2025 14:32:22 +0000
Message-ID: <421807.patch.6554afc3ba8f@nixpkgs.nixlore.dev>
In-Reply-To: <421807@nixpkgs.nixlore.dev>
References: <421807@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/421807/commits/6554afc3ba8f7fa197b3bcebd3c5e17a186bc5b1
X-GitHub-Login: skowalak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pa/paisa/package.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/by-name/pa/paisa/package.nix b/pkgs/by-name/pa/paisa/package.nix
index 2e92515d2873..6bc71b13afb7 100644
--- a/pkgs/by-name/pa/paisa/package.nix
+++ b/pkgs/by-name/pa/paisa/package.nix
@@ -79,6 +79,10 @@ buildGoModule (finalAttrs: {
   ];
   versionCheckProgramArg = "version";
 
+  passthru.tests = {
+    inherit (nixosTests) paisa;
+  };
+
   preBuild = ''
     cp -r ${finalAttrs.frontend}/web/static ./web
   '';
