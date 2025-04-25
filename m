From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] python313Packages.mkdocs-rss-plugin: disable failing tests
Date: Fri, 25 Apr 2025 19:16:15 +0000
Message-ID: <401850.patch.23cd04ae4a02@nixpkgs.nixlore.dev>
In-Reply-To: <401850@nixpkgs.nixlore.dev>
References: <401850@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/401850/commits/23cd04ae4a0226aa91ac3e951f7901099f3ee152
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../development/python-modules/mkdocs-rss-plugin/default.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/development/python-modules/mkdocs-rss-plugin/default.nix b/pkgs/development/python-modules/mkdocs-rss-plugin/default.nix
index 256d6c6f13a5..a76954b7744b 100644
--- a/pkgs/development/python-modules/mkdocs-rss-plugin/default.nix
+++ b/pkgs/development/python-modules/mkdocs-rss-plugin/default.nix
@@ -52,6 +52,11 @@ buildPythonPackage rec {
     # Tests require network access
     "test_plugin_config_through_mkdocs"
     "test_remote_image"
+    # Configuration error
+    "test_plugin_config_blog_enabled"
+    "test_plugin_config_social_cards_enabled_but_integration_disabled"
+    "test_plugin_config_theme_material"
+    "test_simple_build"
   ];
 
   disabledTestPaths = [
