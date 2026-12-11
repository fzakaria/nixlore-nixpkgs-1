From: "Otavio Salvador" <otavio@ossystems.tech>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] robotframework-tidy: disable test broken by click 8.5 message change
Date: Fri, 11 Dec 2026 19:21:40 +0000
Message-ID: <600968.patch.ab47dea4921c@nixpkgs.nixlore.dev>
In-Reply-To: <600968@nixpkgs.nixlore.dev>
References: <600968@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600968/commits/ab47dea4921cbcc7d5b050c27bb6b89887e55c62
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

click 8.5 changed the NoSuchOption message from "No such option: x" to
"No such option 'x'.". test_read_invalid_option_config asserts the old
text, so the check phase fails on master and release-26.11. The option
validation itself still works; only the asserted text is different.

Assisted-by: Claude Code (claude-opus-5-5)
(cherry picked from commit 340d098f249bae968476e39766bc57f28099b7ef)
---
 pkgs/by-name/ro/robotframework-tidy/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/ro/robotframework-tidy/package.nix b/pkgs/by-name/ro/robotframework-tidy/package.nix
index 4396be5b2c42..2022de65a5b8 100644
--- a/pkgs/by-name/ro/robotframework-tidy/package.nix
+++ b/pkgs/by-name/ro/robotframework-tidy/package.nix
@@ -46,6 +46,7 @@ python3.pkgs.buildPythonApplication (finalAttrs: {
     "tests/utest/test_cli.py::TestGenerateConfig::test_generate_config_ignore_existing_config"
     "tests/utest/test_cli.py::TestGenerateConfig::test_generate_config_with_cli_config"
     "tests/utest/test_cli.py::TestGenerateConfig::test_missing_dependency"
+    "tests/utest/test_cli.py::TestCli::test_read_invalid_option_config"
   ];
 
   meta = {
