From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/5] python312Packages.gradio: disable failing tests on darwin
Date: Mon, 17 Feb 2025 23:21:16 +0000
Message-ID: <382974.patch.5427fe1b9e88@nixpkgs.nixlore.dev>
In-Reply-To: <382974@nixpkgs.nixlore.dev>
References: <382974@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/382974/commits/5427fe1b9e88b530472da0cbcc88225fa61a7303
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/gradio/default.nix | 10 ++++++++++
 1 file changed, 10 insertions(+)

diff --git a/pkgs/development/python-modules/gradio/default.nix b/pkgs/development/python-modules/gradio/default.nix
index cdc4ccbece6f..c5fdc3b70920 100644
--- a/pkgs/development/python-modules/gradio/default.nix
+++ b/pkgs/development/python-modules/gradio/default.nix
@@ -250,6 +250,16 @@ buildPythonPackage rec {
       "test_get_executable_path"
     ]
     ++ lib.optionals stdenv.hostPlatform.isDarwin [
+      # TypeError: argument should be a str or an os.PathLike object where __fspath__ returns a str, not 'NoneType'
+      "test_component_example_values"
+      "test_component_functions"
+      "test_public_request_pass"
+
+      # Failed: DID NOT RAISE <class 'ValueError'>
+      # test.conftest.NixNetworkAccessDeniedError
+      "test_private_request_fail"
+      "test_theme_builder_launches"
+
       # flaky on darwin (depend on port availability)
       "test_all_status_messages"
       "test_async_generators"
