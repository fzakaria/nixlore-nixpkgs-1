From: "Michael Maurer" <mjmaurer777@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] aider-chat: add full playwright support (under withPlaywright)
Date: Sat, 01 Mar 2025 01:50:16 +0000
Message-ID: <385972.patch.e714b7ce00ca@nixpkgs.nixlore.dev>
In-Reply-To: <385972@nixpkgs.nixlore.dev>
References: <385972@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/385972/commits/e714b7ce00ca4d2bb7ab1d1b3f26af1d0ec537a0
X-GitHub-Login: mjmaurer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/aider-chat/default.nix | 8 +++++++-
 1 file changed, 7 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/aider-chat/default.nix b/pkgs/development/python-modules/aider-chat/default.nix
index 518bc74638ac..1cf0707f3118 100644
--- a/pkgs/development/python-modules/aider-chat/default.nix
+++ b/pkgs/development/python-modules/aider-chat/default.nix
@@ -5,6 +5,7 @@
   fetchFromGitHub,
   gitMinimal,
   portaudio,
+  playwright-driver,
 }:
 
 let
@@ -179,9 +180,14 @@ let
 
     passthru = {
       withPlaywright = aider-chat.overridePythonAttrs (
-        { dependencies, ... }:
+        { dependencies, makeWrapperArgs, propagatedBuildInputs ? [], ... }:
         {
           dependencies = dependencies ++ aider-chat.optional-dependencies.playwright;
+          propagatedBuildInputs = propagatedBuildInputs ++ [ playwright-driver.browsers ];
+          makeWrapperArgs = makeWrapperArgs ++ [
+            "--set PLAYWRIGHT_BROWSERS_PATH ${playwright-driver.browsers}"
+            "--set PLAYWRIGHT_SKIP_VALIDATE_HOST_REQUIREMENTS=true"
+          ];
         }
       );
     };
