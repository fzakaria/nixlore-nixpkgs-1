From: "Adam Joseph" <adam@westernsemico.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 18/26] pkgs/top-level/release-outpaths.nix: dont short-circuit handleEvalIssue when attrNamesOnly
Date: Thu, 23 Nov 2023 09:36:06 +0000
Message-ID: <269403.patch.563712804eb7@nixpkgs.nixlore.dev>
In-Reply-To: <269403@nixpkgs.nixlore.dev>
References: <269403@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/269403/commits/563712804eb70a6b4168ac3ee0645d51a4888bb9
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
