From: "InfinityGhost" <infinity@opentabletdriver.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pkgs-lib.formats.xml: Fix withHeader parameter
Date: Tue, 04 Mar 2025 18:09:11 +0000
Message-ID: <387059.patch.07bcf3e909f5@nixpkgs.nixlore.dev>
In-Reply-To: <387059@nixpkgs.nixlore.dev>
References: <387059@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/387059/commits/07bcf3e909f5db0dcef5bd31885aab3fdeae1d7b
X-GitHub-Login: InfinityGhost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/pkgs-lib/formats.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/pkgs-lib/formats.nix b/pkgs/pkgs-lib/formats.nix
index f01ea4fe44fa..b77903a7580b 100644
--- a/pkgs/pkgs-lib/formats.nix
+++ b/pkgs/pkgs-lib/formats.nix
@@ -620,7 +620,7 @@ rec {
                   import xmltodict
 
                   with open(os.environ["valuePath"], "r") as f:
-                      print(xmltodict.unparse(json.load(f), full_document=${toString withHeader}, pretty=True, indent=" " * 2))
+                      print(xmltodict.unparse(json.load(f), full_document=${if withHeader then "True" else "False"}, pretty=True, indent=" " * 2))
                 '';
                 passAsFile = [
                   "value"
