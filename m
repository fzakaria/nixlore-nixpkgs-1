From: "Lin Jian" <me@linj.tech>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] emacs28: patch CVE-2022-45939
Date: Tue, 26 Mar 2024 07:01:56 +0000
Message-ID: <299104.patch.2efa191d6300@nixpkgs.nixlore.dev>
In-Reply-To: <299104@nixpkgs.nixlore.dev>
References: <299104@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/299104/commits/2efa191d63008e3eebdeb900762c82d3ba4d9709
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://www.cve.org/CVERecord?id=CVE-2022-45939
(cherry picked from commit 0ccce9b3e6c969f2db54e9b28c9ca2c68894af4d)
---
 pkgs/applications/editors/emacs/sources.nix | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/pkgs/applications/editors/emacs/sources.nix b/pkgs/applications/editors/emacs/sources.nix
index c921a075d8fd..7b0f893a4e43 100644
--- a/pkgs/applications/editors/emacs/sources.nix
+++ b/pkgs/applications/editors/emacs/sources.nix
@@ -73,6 +73,13 @@ in
     variant = "mainline";
     rev = "28.2";
     hash = "sha256-4oSLcUDR0MOEt53QOiZSVU8kPJ67GwugmBxdX3F15Ag=";
+    patches = fetchpatch: [
+      # CVE-2022-45939
+      (fetchpatch {
+        url = "https://git.savannah.gnu.org/cgit/emacs.git/patch/?id=d48bb4874bc6cd3e69c7a15fc3c91cc141025c51";
+        hash = "sha256-TiBQkexn/eb6+IqJNDqR/Rn7S7LVdHmL/21A5tGsyJs=";
+      })
+    ];
   });
 
   emacs29 = import ./make-emacs.nix (mkArgs {
