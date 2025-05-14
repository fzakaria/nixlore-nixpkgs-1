From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python313Packages.smolagents: disable test requiring network access
Date: Wed, 14 May 2025 00:38:15 +0000
Message-ID: <406897.patch.3aa7aaac5394@nixpkgs.nixlore.dev>
In-Reply-To: <406897@nixpkgs.nixlore.dev>
References: <406897@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/406897/commits/3aa7aaac5394dcd2eb928af69eec1e59e4d6c56a
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It fails with

    AssertionError: assert 'Missing API Key' in '<ExceptionInfo litellm.APIError: APIError: GroqException - [Errno -3] Temporary failure in name resolution tblen=7>'
---
 pkgs/development/python-modules/smolagents/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/python-modules/smolagents/default.nix b/pkgs/development/python-modules/smolagents/default.nix
index 083d5166fc8f..c7a795e44ee1 100644
--- a/pkgs/development/python-modules/smolagents/default.nix
+++ b/pkgs/development/python-modules/smolagents/default.nix
@@ -123,6 +123,7 @@ buildPythonPackage rec {
       "test_vision_web_browser_main"
       # Tests require network access
       "test_agent_type_output"
+      "test_call_different_providers_without_key"
       "test_can_import_sklearn_if_explicitly_authorized"
       "test_transformers_message_no_tool"
       "test_transformers_message_vl_no_tool"
