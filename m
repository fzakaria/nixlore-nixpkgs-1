From: "Adam Joseph" <adam@westernsemico.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 018/100] pkgs/top-level/release-outpaths.nix: dont short-circuit handleEvalIssue when attrNamesOnly
Date: Thu, 30 Nov 2023 04:13:57 +0000
Message-ID: <271101.patch.4089d9fe0b15@nixpkgs.nixlore.dev>
In-Reply-To: <271101@nixpkgs.nixlore.dev>
References: <271101@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/271101/commits/4089d9fe0b1529cf72869ce6422a833fb1699d9d
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/release-outpaths.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/top-level/release-outpaths.nix b/pkgs/top-level/release-outpaths.nix
index 3a9cf15247a2..854fb8a361dc 100644
--- a/pkgs/top-level/release-outpaths.nix
+++ b/pkgs/top-level/release-outpaths.nix
@@ -41,7 +41,6 @@ let
           checkMeta = checkMeta;
 
           handleEvalIssue = reason: errormsg:
-            if attrNamesOnly then true else
             let
               fatalErrors = [
                 "unknown-meta"
