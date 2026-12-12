From: "Polyfloyd" <floyd@polyfloyd.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] cjose: add updateScript
Date: Sat, 12 Dec 2026 11:25:02 +0000
Message-ID: <601263.patch.f855aa80ba85@nixpkgs.nixlore.dev>
In-Reply-To: <601263@nixpkgs.nixlore.dev>
References: <601263@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601263/commits/f855aa80ba856f0ae344af518df9b5a66ef028fd
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (Claude Opus 5.5)
(cherry picked from commit 0559cb72043c5c067b410cbe7de10c6aba41dbca)
---
 pkgs/by-name/cj/cjose/package.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/by-name/cj/cjose/package.nix b/pkgs/by-name/cj/cjose/package.nix
index fad4007eaa9f..ecd3fbf7d06b 100644
--- a/pkgs/by-name/cj/cjose/package.nix
+++ b/pkgs/by-name/cj/cjose/package.nix
@@ -8,6 +8,7 @@
   check,
   jansson,
   openssl,
+  nix-update-script,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
@@ -37,6 +38,8 @@ stdenv.mkDerivation (finalAttrs: {
     "--with-openssl=${openssl.dev}"
   ];
 
+  passthru.updateScript = nix-update-script { };
+
   meta = {
     homepage = "https://github.com/OpenIDC/cjose";
     changelog = "https://github.com/OpenIDC/cjose/blob/v${finalAttrs.version}/CHANGELOG.md";
