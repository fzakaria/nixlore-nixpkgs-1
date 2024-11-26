From: "David McFarland" <corngood@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] python312Packages.identify: move pytestCheckHook to nativeCheckInputs
Date: Tue, 26 Nov 2024 18:12:42 +0000
Message-ID: <359359.patch.e04ae2cb0b40@nixpkgs.nixlore.dev>
In-Reply-To: <359359@nixpkgs.nixlore.dev>
References: <359359@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/359359/commits/e04ae2cb0b406da0973bc6d11762e331ea6365ce
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/identify/default.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/identify/default.nix b/pkgs/development/python-modules/identify/default.nix
index 2de402aef215..b94c5b765b67 100644
--- a/pkgs/development/python-modules/identify/default.nix
+++ b/pkgs/development/python-modules/identify/default.nix
@@ -27,10 +27,13 @@ buildPythonPackage rec {
 
   dependencies = [
     editdistance-s
-    pytestCheckHook
     ukkonen
   ];
 
+  nativeCheckInputs = [
+    pytestCheckHook
+  ];
+
   pythonImportsCheck = [ "identify" ];
 
   meta = with lib; {
