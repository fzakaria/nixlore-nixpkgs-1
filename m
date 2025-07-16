From: "dwt" <dwt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] llm-github-copilot: init at 0.3.1
Date: Wed, 16 Jul 2025 17:11:49 +0000
Message-ID: <423311.c3079516643@nixpkgs.nixlore.dev>
In-Reply-To: <423311@nixpkgs.nixlore.dev>
References: <423311@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/423311#issuecomment-3079516643
X-GitHub-Login: dwt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have created a pull request upstream, which makes the tests pass on my machine with this diff:

```diff
diff --git a/pkgs/development/python-modules/llm-github-copilot/default.nix b/pkgs/development/python-modules/llm-github-copilot/default.nix
index f2c37dd7ccd7..aa7bfb9a3d35 100644
--- a/pkgs/development/python-modules/llm-github-copilot/default.nix
+++ b/pkgs/development/python-modules/llm-github-copilot/default.nix
@@ -8,6 +8,8 @@
   llm-github-copilot,
   pytestCheckHook,
   writableTmpDirAsHomeHook,
+  pytest-vcr,
+  pytest-asyncio,
 }:
 
 buildPythonPackage rec {
@@ -16,10 +18,10 @@ buildPythonPackage rec {
   pyproject = true;
 
   src = fetchFromGitHub {
-    owner = "jmdaly";
+    owner = "dwt";
     repo = "llm-github-copilot";
-    tag = version;
-    hash = "sha256-BKbDhsW6gIZVcQvkUB5TKmNqQzIjQTMMhNZiO9VWO3s=";
+    rev = "dc5078a8c3f068c914419595f32858cb97df1ab2";
+    hash = "sha256-sURCheFkfCwoTJ1tQitVHa8xgV60SFCfiQ1mISBixT4=";
   };
 
   build-system = [ setuptools ];
@@ -29,24 +31,26 @@ buildPythonPackage rec {
   nativeCheckInputs = [
     pytestCheckHook
     writableTmpDirAsHomeHook
+    pytest-vcr
+    pytest-asyncio
   ];
 
-  disabledTests = lib.optionals stdenv.isDarwin [
-    # The following tests fail on darwin even with the writableTmpDirAsHomeHook
-    # nativeCheckInput, because the code path they test calls methods from the
-    # llm package, which use os.path.expanduser. Despite the documentation for
-    # os.path.expanduser stating that
-    # "an initial ~ is replaced by the environment variable HOME if it is set"
-    # somehow neither $HOME or a $LLM_USER_PATH variable exported in the
-    # preCheck phase resolve the issue:
-    # Operation not permitted: '/var/empty/Library'
-    "test_prompt"
-    "test_model_variants"
-    "test_options"
-    "test_authenticator"
-    "test_authenticator_has_valid_credentials"
-    "test_authenticator_get_access_token"
-  ];
+  # disabledTests = lib.optionals stdenv.isDarwin [
+  #   # The following tests fail on darwin even with the writableTmpDirAsHomeHook
+  #   # nativeCheckInput, because the code path they test calls methods from the
+  #   # llm package, which use os.path.expanduser. Despite the documentation for
+  #   # os.path.expanduser stating that
+  #   # "an initial ~ is replaced by the environment variable HOME if it is set"
+  #   # somehow neither $HOME or a $LLM_USER_PATH variable exported in the
+  #   # preCheck phase resolve the issue:
+  #   # Operation not permitted: '/var/empty/Library'
+  #   "test_prompt"
+  #   "test_model_variants"
+  #   "test_options"
+  #   "test_authenticator"
+  #   "test_authenticator_has_valid_credentials"
+  #   "test_authenticator_get_access_token"
+  # ];
 
   pythonImportsCheck = [ "llm_github_copilot" ];
 
```

using this command to check: `nix-build --attr python3Packages.llm-github-copilot`
