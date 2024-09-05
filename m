From: "Konstantin Alekseev" <konstantin@kotify.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.playwright: fix cli path
Date: Thu, 05 Sep 2024 18:07:08 +0000
Message-ID: <339866.patch.0f740aafd8bf@nixpkgs.nixlore.dev>
In-Reply-To: <339866@nixpkgs.nixlore.dev>
References: <339866@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/339866/commits/0f740aafd8bfc182be8ea0e90b4e52e36cada388
X-GitHub-Login: kalekseev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/playwright/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/playwright/default.nix b/pkgs/development/python-modules/playwright/default.nix
index 217e8d7cd292..1c215be9d897 100644
--- a/pkgs/development/python-modules/playwright/default.nix
+++ b/pkgs/development/python-modules/playwright/default.nix
@@ -66,7 +66,7 @@ buildPythonPackage rec {
     # Set the correct driver path with the help of a patch in patches
     substituteInPlace playwright/_impl/_driver.py \
       --replace-fail "@node@" "${lib.getExe nodejs}" \
-      --replace-fail "@driver@" "${driver}/package/cli.js"
+      --replace-fail "@driver@" "${driver}/cli.js"
   '';
 
   nativeBuildInputs = [
