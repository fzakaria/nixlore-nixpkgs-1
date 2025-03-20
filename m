From: "KSJ2000" <katsho123@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] test darwin sandbox nixpkgs-review-gha
Date: Thu, 20 Mar 2025 09:04:34 +0000
Message-ID: <391518.patch.40fb69e50d19@nixpkgs.nixlore.dev>
In-Reply-To: <391518@nixpkgs.nixlore.dev>
References: <391518@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/391518/commits/40fb69e50d1926d35fb1de2ad71eb0e5daef00d8
X-GitHub-Login: KSJ2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sp/spider/package.nix | 34 +++++++++++-------------------
 1 file changed, 12 insertions(+), 22 deletions(-)

diff --git a/pkgs/by-name/sp/spider/package.nix b/pkgs/by-name/sp/spider/package.nix
index ff94172eeae9..79c7079f517c 100644
--- a/pkgs/by-name/sp/spider/package.nix
+++ b/pkgs/by-name/sp/spider/package.nix
@@ -43,28 +43,18 @@ rustPlatform.buildRustPackage (finalAttrs: {
     ZSTD_SYS_USE_PKG_CONFIG = true;
   };
 
-  checkFlags =
-    [
-      # Sandbox limitation: no network or io_uring
-      "--skip=website::crawl"
-      "--skip=website::scrape"
-      "--skip=website::test_crawl_subdomains"
-      "--skip=website::test_crawl_tld"
-      "--skip=website::test_respect_robots_txt"
-      "--skip=page::parse_links"
-      "--skip=page::test_status_code"
-      "--skip=pdl_is_fresh"
-      "--skip=verify_revision_available"
-    ]
-    ++ lib.optionals stdenv.isDarwin [
-      # Sandbox limitation: attempted to create a NULL object
-      "--skip=website::test_link_duplicates"
-      "--skip=website::not_crawl_blacklist"
-      "--skip=website::test_crawl_budget"
-      "--skip=website::test_crawl_subscription"
-      "--skip=website::Website::subscribe_guard"
-      "--skip=website::Website::subscribe"
-    ];
+  checkFlags = [
+    # Sandbox limitation: no network or io_uring
+    "--skip=website::crawl"
+    "--skip=website::scrape"
+    "--skip=website::test_crawl_subdomains"
+    "--skip=website::test_crawl_tld"
+    "--skip=website::test_respect_robots_txt"
+    "--skip=page::parse_links"
+    "--skip=page::test_status_code"
+    "--skip=pdl_is_fresh"
+    "--skip=verify_revision_available"
+  ];
 
   doInstallCheck = true;
   nativeInstallCheckInputs = [ versionCheckHook ];
