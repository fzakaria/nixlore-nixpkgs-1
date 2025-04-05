From: "Emily" <vcs@emily.moe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gitoxide: mark as vulnerable
Date: Sat, 05 Apr 2025 07:41:37 +0000
Message-ID: <396226.patch.c368fe2e665b@nixpkgs.nixlore.dev>
In-Reply-To: <396226@nixpkgs.nixlore.dev>
References: <396226@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/396226/commits/c368fe2e665bd0963356a5f9f6030b17281c84d5
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/version-management/gitoxide/default.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/applications/version-management/gitoxide/default.nix b/pkgs/applications/version-management/gitoxide/default.nix
index bcc642d139e4..b25aab2ab772 100644
--- a/pkgs/applications/version-management/gitoxide/default.nix
+++ b/pkgs/applications/version-management/gitoxide/default.nix
@@ -62,5 +62,8 @@ rustPlatform.buildRustPackage rec {
       asl20
     ];
     maintainers = with maintainers; [ syberant ];
+    knownVulnerabilities = [
+      "CVE-2025-31130 / GHSA-2frx-2596-x5r6 – consider using gitoxide from 25.05/unstable"
+    ];
   };
 }
