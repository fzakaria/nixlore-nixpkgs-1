From: "FliegendeWurst" <arne.keller@posteo.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python312Packages.graphql-core: allow Poetry 2
Date: Fri, 10 Jan 2025 14:03:37 +0000
Message-ID: <372660.patch.004a799d492e@nixpkgs.nixlore.dev>
In-Reply-To: <372660@nixpkgs.nixlore.dev>
References: <372660@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/372660/commits/004a799d492ef5f117b8116054fc96639515db61
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/graphql-core/default.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/graphql-core/default.nix b/pkgs/development/python-modules/graphql-core/default.nix
index 03463b006e6d..b1d4850be7d9 100644
--- a/pkgs/development/python-modules/graphql-core/default.nix
+++ b/pkgs/development/python-modules/graphql-core/default.nix
@@ -25,7 +25,8 @@ buildPythonPackage rec {
 
   postPatch = ''
     substituteInPlace pyproject.toml \
-      --replace-fail ', "setuptools>=59,<70"' ""
+      --replace-fail ', "setuptools>=59,<70"' "" \
+      --replace-fail 'poetry_core>=1,<2' 'poetry_core'
   '';
 
   build-system = [
