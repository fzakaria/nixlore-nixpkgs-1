From: "sternenseemann" <sternenseemann@systemli.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] pandoc: make reference workaround conditional on typst version
Date: Thu, 23 Jan 2025 19:14:56 +0000
Message-ID: <376201.patch.31fd0af6b69b@nixpkgs.nixlore.dev>
In-Reply-To: <376201@nixpkgs.nixlore.dev>
References: <376201@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/376201/commits/31fd0af6b69b0e046e9f7a480d3e2a4dd454550a
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This prevents an unnecessary rebuild of pkgs.pandoc which is very
expensive.
---
 pkgs/by-name/pa/pandoc/package.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/by-name/pa/pandoc/package.nix b/pkgs/by-name/pa/pandoc/package.nix
index 6c0081ae32fd..50fb8bb20c5d 100644
--- a/pkgs/by-name/pa/pandoc/package.nix
+++ b/pkgs/by-name/pa/pandoc/package.nix
@@ -39,6 +39,9 @@ in
       remove-references-to \
         -t ${pandoc-cli.scope.pandoc} \
         $out/bin/pandoc
+    ''
+    # https://github.com/jgm/typst-hs/commit/9707b74ce60d71c2ba0f35249ffbd01dea197a6e
+    + lib.optionalString (lib.versionAtLeast pandoc-cli.scope.typst.version "0.6.1") ''
       remove-references-to \
         -t ${pandoc-cli.scope.typst} \
         $out/bin/pandoc
