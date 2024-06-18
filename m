From: "Thomas Gerbet" <thomas@gerbet.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 073/100] cve-bin-tool: apply patch to avoid a patch traversal when opening a tar file
Date: Tue, 18 Jun 2024 08:55:11 +0000
Message-ID: <320724.patch.148c24fd56dc@nixpkgs.nixlore.dev>
In-Reply-To: <320724@nixpkgs.nixlore.dev>
References: <320724@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/320724/commits/148c24fd56dcea055accd8f4f0a4fba5e7eb75e5
X-GitHub-Login: mofrim
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://www.openwall.com/lists/oss-security/2024/05/26/1

Also applied the fix to download CVE data from curl datasources. The issue
prevented me to properly test the change. Upgrading to 3.2.1 required
more work.
---
 pkgs/tools/security/cve-bin-tool/default.nix | 13 +++++++++++++
 1 file changed, 13 insertions(+)

diff --git a/pkgs/tools/security/cve-bin-tool/default.nix b/pkgs/tools/security/cve-bin-tool/default.nix
index 88b52da21eb3..0dcddf8cc815 100644
--- a/pkgs/tools/security/cve-bin-tool/default.nix
+++ b/pkgs/tools/security/cve-bin-tool/default.nix
@@ -89,6 +89,19 @@ buildPythonApplication rec {
       url = "https://github.com/intel/cve-bin-tool/commit/6f9bd565219932c565c1443ac467fe4163408dd8.patch";
       hash = "sha256-Glj6qiOvmvsuetXn4tysyiN/vrcOPFLORh+u3BoGzCI=";
     })
+    # https://github.com/intel/cve-bin-tool/issues/2977 and https://github.com/intel/cve-bin-tool/issues/2969
+    (fetchpatch {
+      name = "fix-curl-datasource.patch";
+      url = "https://github.com/intel/cve-bin-tool/commit/499e0a036e8abf39b3dcdae5377dc61eb8d4a26f.patch";
+      hash = "sha256-fwvlKwOGiD2Bqr8tjTreukF1ZqaSEspQlVnLbmxYEOk=";
+    })
+    # https://www.openwall.com/lists/oss-security/2024/05/26/1
+    (fetchpatch {
+      name = "path-traversal-tar-extract.patch";
+      url = "https://github.com/intel/cve-bin-tool/commit/b4feb03f19acecc1bb8b18db192d87a510819c24.patch";
+      hash = "sha256-r7WBnuunZoKlq3404kkoaPrTD+QQRw3H2SNsWXC8GUs=";
+      excludes = [ ".pre-commit-config.yaml" ];
+    })
   ];
 
   # Wants to open a sqlite database, access the internet, etc
