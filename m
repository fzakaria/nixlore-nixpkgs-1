From: "Guanran Wang" <guanran928@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] hysteria: disable update check
Date: Mon, 29 Apr 2024 02:03:58 +0000
Message-ID: <307601.patch.a20da2111ab7@nixpkgs.nixlore.dev>
In-Reply-To: <307601@nixpkgs.nixlore.dev>
References: <307601@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/307601/commits/a20da2111ab7744531327587ce35b518df8cf174
X-GitHub-Login: Guanran928
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/hy/hysteria/package.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/by-name/hy/hysteria/package.nix b/pkgs/by-name/hy/hysteria/package.nix
index b479be8564c5..411fc494aba2 100644
--- a/pkgs/by-name/hy/hysteria/package.nix
+++ b/pkgs/by-name/hy/hysteria/package.nix
@@ -2,6 +2,7 @@
   lib,
   fetchFromGitHub,
   buildGoModule,
+  makeBinaryWrapper,
   nix-update-script,
 }:
 buildGoModule (finalAttrs: {
@@ -29,8 +30,13 @@ buildGoModule (finalAttrs: {
       "-X ${cmd}.appType=release"
     ];
 
+  nativeBuildInputs = [ makeBinaryWrapper ];
+
   postInstall = ''
     mv $out/bin/app $out/bin/hysteria
+
+    wrapProgram $out/bin/hysteria \
+      --add-flags "--disable-update-check"
   '';
 
   # Network required
