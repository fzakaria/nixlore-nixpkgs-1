From: "Alois Wohlschlager" <alois1@gmx-topmail.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] lixVersions: don't allowGitDependencies
Date: Sun, 02 Feb 2025 10:04:45 +0000
Message-ID: <378771.patch.8c90e7887c3d@nixpkgs.nixlore.dev>
In-Reply-To: <378771@nixpkgs.nixlore.dev>
References: <378771@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/378771/commits/8c90e7887c3d48215bc43c3e26bd822994a55712
X-GitHub-Login: alois31
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Without allowGitDependencies set to false, there is a dependency chain
fetchCargoVendor -> nix-prefetch-git -> nix. This would cause infinite
recursion when the nix package was overlaid with Lix. Since lix-doc does not
have Git dependencies, simply disallow them.

Fixes: https://github.com/NixOS/nixpkgs/issues/378715
---
 pkgs/tools/package-management/lix/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/tools/package-management/lix/default.nix b/pkgs/tools/package-management/lix/default.nix
index 1acc5e2efb48..3f981637253c 100644
--- a/pkgs/tools/package-management/lix/default.nix
+++ b/pkgs/tools/package-management/lix/default.nix
@@ -68,6 +68,7 @@ lib.makeExtensible (self: {
       docCargoDeps = rustPlatform.fetchCargoVendor {
         name = "lix-doc-${version}";
         inherit src;
+        allowGitDependencies = false;
         sourceRoot = "${src.name or src}/lix-doc";
         hash = "sha256-VPcrf78gfLlkTRrcbLkPgLOk0o6lsOJBm6HYLvavpNU=";
       };
@@ -88,6 +89,7 @@ lib.makeExtensible (self: {
       docCargoDeps = rustPlatform.fetchCargoVendor {
         name = "lix-doc-${version}";
         inherit src;
+        allowGitDependencies = false;
         sourceRoot = "${src.name or src}/lix-doc";
         hash = "sha256-U820gvcbQIBaFr2OWPidfFIDXycDFGgXX1NpWDDqENs=";
       };
