From: =?utf-8?q?Gutyina_Gerg=C5=91?= <gutyina.gergo.2@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/5] python312Packages.textual: fix build
Date: Tue, 11 Feb 2025 00:42:27 +0000
Message-ID: <381030.patch.1d8237d0b12d@nixpkgs.nixlore.dev>
In-Reply-To: <381030@nixpkgs.nixlore.dev>
References: <381030@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/381030/commits/1d8237d0b12d3624605608a34899edf5872cf69c
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../development/python-modules/textual/default.nix | 14 ++++++++++++++
 1 file changed, 14 insertions(+)

diff --git a/pkgs/development/python-modules/textual/default.nix b/pkgs/development/python-modules/textual/default.nix
index 0bcc0d1f5a08..4a5d3d2c154e 100644
--- a/pkgs/development/python-modules/textual/default.nix
+++ b/pkgs/development/python-modules/textual/default.nix
@@ -78,6 +78,20 @@ buildPythonPackage rec {
       # https://github.com/Textualize/textual/issues/5449
       "test_setting_unknown_language"
       "test_update_highlight_query"
+
+      # Very flaky after pytest-asyncio bump: https://github.com/NixOS/nixpkgs/commit/e7e5cb87912505e13a5aa0125ca13267d7ffeaa3
+      # https://github.com/Textualize/textual/issues/5511
+      "test_focus_chain"
+      "test_allow_focus"
+      "test_focus_next_and_previous_with_type_selector_without_self"
+      "test_focus_next_wrap_around"
+      "test_focus_next_and_previous"
+      "test_focus_previous_wrap_around"
+      "test_no_focus_empty_selector"
+      "test_wrap_around_selector"
+      "test_focus_next_and_previous_with_type_selector"
+      "test_focus_next_and_previous_with_str_selector"
+      "test_focus_next_and_previous_with_str_selector_without_self"
     ]
     ++ lib.optionals (pythonAtLeast "3.13") [
       # https://github.com/Textualize/textual/issues/5327
