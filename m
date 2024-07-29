From: "Peter Hoeg" <peter@hoeg.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pwgen-secure: recent python versions does not like invalid escape sequences
Date: Mon, 29 Jul 2024 07:42:23 +0000
Message-ID: <330814.patch.74cc36179861@nixpkgs.nixlore.dev>
In-Reply-To: <330814@nixpkgs.nixlore.dev>
References: <330814@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/330814/commits/74cc36179861e38a80a6f6587f91554e34412d3c
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/security/pwgen-secure/default.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/tools/security/pwgen-secure/default.nix b/pkgs/tools/security/pwgen-secure/default.nix
index 44ccd79fd39b..cc88e4387537 100644
--- a/pkgs/tools/security/pwgen-secure/default.nix
+++ b/pkgs/tools/security/pwgen-secure/default.nix
@@ -23,8 +23,11 @@ buildPythonApplication rec {
   postPatch = ''
     shareDir=$out/share/${pname}
 
+    substituteInPlace spwgen.py \
+      --replace-fail ' \ ' ' \\ '
+
     substituteInPlace pwgen_secure/rpg.py \
-      --replace "os.path.join(path, 'words.txt')" "os.path.join('$shareDir', 'words.txt')"
+      --replace-fail "os.path.join(path, 'words.txt')" "os.path.join('$shareDir', 'words.txt')"
   '';
 
   propagatedBuildInputs = with python3Packages; [ docopt ];
