From: "Rintaro Okamura" <rintaro.okamura@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] regal: add ldflags to show version
Date: Sat, 28 Sep 2024 09:30:09 +0000
Message-ID: <345059.patch.bf911d25639f@nixpkgs.nixlore.dev>
In-Reply-To: <345059@nixpkgs.nixlore.dev>
References: <345059@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/345059/commits/bf911d25639f1a5858578cc7b0e12fadad57eb59
X-GitHub-Login: rinx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

this is used by `version` subcommand

Signed-off-by: Rintaro Okamura <rintaro.okamura@gmail.com>
---
 pkgs/by-name/re/regal/package.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/by-name/re/regal/package.nix b/pkgs/by-name/re/regal/package.nix
index ff729115eef0..19bf4bbb4b4f 100644
--- a/pkgs/by-name/re/regal/package.nix
+++ b/pkgs/by-name/re/regal/package.nix
@@ -13,6 +13,12 @@ buildGoModule rec {
 
   vendorHash = "sha256-Yl8ZFEiAJRAetc3e2ZdrbTdYhx/Ek9nr3mMQ0H7+aGM=";
 
+  ldflags = [
+    "-s" "-w"
+    "-X github.com/styrainc/regal/pkg/version.Version=${version}"
+    "-X github.com/styrainc/regal/pkg/version.Commit=${version}"
+  ];
+
   meta = with lib; {
     description = "Linter and language server for Rego";
     mainProgram = "regal";
