From: "Marius Kleidl" <marius@transloadit.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] tusd: embed version in binary
Date: Tue, 20 May 2025 10:23:27 +0000
Message-ID: <409019.patch.8218b99b746d@nixpkgs.nixlore.dev>
In-Reply-To: <409019@nixpkgs.nixlore.dev>
References: <409019@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/409019/commits/8218b99b746d4c30a16b990746a513bf89fc0866
X-GitHub-Login: Acconut
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Currently, tusd reports 'n/a' when its version is queried using `tusd -version`.
This change embeds the current version during the build process, so it correctly
reports the value.

See https://github.com/tus/tusd/blob/8e66333a019e500eb1c5a0b9843342606382ef5e/scripts/build_funcs.sh#L20
---
 pkgs/by-name/tu/tusd/package.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/by-name/tu/tusd/package.nix b/pkgs/by-name/tu/tusd/package.nix
index 5cc36513d403..2e0febe8adaf 100644
--- a/pkgs/by-name/tu/tusd/package.nix
+++ b/pkgs/by-name/tu/tusd/package.nix
@@ -18,6 +18,10 @@ buildGoModule rec {
 
   vendorHash = "sha256-YununGyB72zE0tmqO3BREJeMTjCuy/1fhPHC5r8OLjg=";
 
+  ldflags = [
+    "-X github.com/tus/tusd/v2/cmd/tusd/cli.VersionName=v${version}"
+  ];
+
   # Tests need the path to the binary:
   # https://github.com/tus/tusd/blob/0e52ad650abed02ec961353bb0c3c8bc36650d2c/internal/e2e/e2e_test.go#L37
   preCheck = ''
