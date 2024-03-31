From: "imad.nyc" <me@imad.nyc>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pandoc-include: add update.sh
Date: Sun, 31 Mar 2024 23:33:43 +0000
Message-ID: <300581.patch.e466d10cbfae@nixpkgs.nixlore.dev>
In-Reply-To: <300581@nixpkgs.nixlore.dev>
References: <300581@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/300581/commits/e466d10cbfaed0b3a444fb21bc626a5df95e9dd7
X-GitHub-Login: imadnyc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/misc/pandoc-include/default.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/tools/misc/pandoc-include/default.nix b/pkgs/tools/misc/pandoc-include/default.nix
index d55821f92099..fa7b97e9bf18 100644
--- a/pkgs/tools/misc/pandoc-include/default.nix
+++ b/pkgs/tools/misc/pandoc-include/default.nix
@@ -5,6 +5,7 @@
 , panflute
 , lxml
 , setuptools
+, nix-update-script
 }:
 
 buildPythonApplication rec {
@@ -23,6 +24,8 @@ buildPythonApplication rec {
     setuptools
   ];
 
+  passthru.updateScript = nix-update-script {};
+
   propagatedBuildInputs = [ natsort panflute lxml ];
 
   pythonImportsCheck = [ "pandoc_include.main" ];
