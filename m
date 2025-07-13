From: "dwt" <dwt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] llm-github-copilot: init at 0.3.1
Date: Sun, 13 Jul 2025 19:24:11 +0000
Message-ID: <423311.c3067256324@nixpkgs.nixlore.dev>
In-Reply-To: <423311@nixpkgs.nixlore.dev>
References: <423311@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/423311#issuecomment-3067256324
X-GitHub-Login: dwt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This patch makes the error message less noisy, as the test dependencies are fulfilled

```diff
diff --git a/pkgs/development/python-modules/llm-github-copilot/default.nix b/pkgs/development/python-modules/llm-github-copilot/default.nix
index f2c37dd7ccd7..6c339dc6e6fb 100644
--- a/pkgs/development/python-modules/llm-github-copilot/default.nix
+++ b/pkgs/development/python-modules/llm-github-copilot/default.nix
@@ -7,6 +7,7 @@
   llm,
   llm-github-copilot,
   pytestCheckHook,
+  pytest-vcr,
+  pytest-asyncio,
   writableTmpDirAsHomeHook,
 }:
 
@@ -29,6 +30,7 @@ buildPythonPackage rec {
   nativeCheckInputs = [
     pytestCheckHook
     writableTmpDirAsHomeHook
+    pytest-vcr
+    pytest-asyncio
   ];
 
   disabledTests = lib.optionals stdenv.isDarwin [
```
