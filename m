From: "Valentin Gagarin" <valentin.gagarin@tweag.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 08/18] fixup attrnames
Date: Tue, 21 May 2024 14:08:12 +0000
Message-ID: <313408.patch.9cbfee57dc7c@nixpkgs.nixlore.dev>
In-Reply-To: <313408@nixpkgs.nixlore.dev>
References: <313408@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/313408/commits/9cbfee57dc7c1c63c9b4d616e1cb19bbc41c6185
X-GitHub-Login: alejandrosame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 doc/doc-support/python-interpreter-table/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/doc/doc-support/python-interpreter-table/default.nix b/doc/doc-support/python-interpreter-table/default.nix
index 83fd84653e62..2e22e28a23ad 100644
--- a/doc/doc-support/python-interpreter-table/default.nix
+++ b/doc/doc-support/python-interpreter-table/default.nix
@@ -9,7 +9,7 @@ let
   data = pkgs.writeText "python-interpreter-table.md"
     (toJSON (import ./collect-data { inherit pkgs; inherit (pkgs) lib; }));
 
-  keys = ''[.pkgKey, (if .aliases == null then "" else .aliases|join(", ") end) , .interpreter]'';
+  keys = ''[.attrname, (if .aliases == null then "" else .aliases|join(", ") end) , .interpreter]'';
 in pkgs.runCommand "python-table-md" {
     EXTRA_PATH = with pkgs; lib.makeBinPath [ jq unixtools.column ];
     inherit data;
