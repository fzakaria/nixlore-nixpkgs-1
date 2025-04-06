From: "Zexin Yuan" <git@yzx9.xyz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] aider-chat: fix flake8 path
Date: Sun, 06 Apr 2025 04:57:16 +0000
Message-ID: <396482.patch.28b2ad68933f@nixpkgs.nixlore.dev>
In-Reply-To: <396482@nixpkgs.nixlore.dev>
References: <396482@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/396482/commits/28b2ad68933f2b579972fb450cd9336868de1f1c
X-GitHub-Login: yzx9
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/aider-chat/default.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/development/python-modules/aider-chat/default.nix b/pkgs/development/python-modules/aider-chat/default.nix
index eb275da05fd8..9fbf3f149465 100644
--- a/pkgs/development/python-modules/aider-chat/default.nix
+++ b/pkgs/development/python-modules/aider-chat/default.nix
@@ -247,6 +247,10 @@ let
       gitMinimal
     ];
 
+    postPatch = ''
+      substituteInPlace aider/linter.py --replace-fail "\"flake8\"" "\"${flake8}\""
+    '';
+
     disabledTestPaths = [
       # Tests require network access
       "tests/scrape/test_scrape.py"
