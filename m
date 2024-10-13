From: "Tristan Ross" <tristan.ross@midstall.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 01/11] lib.meta.platformMatch: expand to partial systems without parsed
Date: Sun, 13 Oct 2024 05:01:21 +0000
Message-ID: <348192.patch.4fc63459324c@nixpkgs.nixlore.dev>
In-Reply-To: <348192@nixpkgs.nixlore.dev>
References: <348192@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/348192/commits/4fc63459324caac299f0b0659251736efa8b58a2
X-GitHub-Login: RossComputerGuy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 lib/meta.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/lib/meta.nix b/lib/meta.nix
index 798e7e74918c..ab86f695a28a 100644
--- a/lib/meta.nix
+++ b/lib/meta.nix
@@ -211,6 +211,8 @@ rec {
 
     3. (modern) a pattern for the platform `parsed` field (see `lib.systems.inspect.patterns`).
 
+    4. (modern) a partial attribute set of the platform structure.
+
     We can inject these into a pattern for the whole of a structured platform,
     and then match that.
 
@@ -249,7 +251,8 @@ rec {
     else matchAttrs (
       # Normalize platform attrset.
       if elem ? parsed then elem
-      else { parsed = elem; }
+      else if elem ? _type && elem._type == "system" then { parsed = elem; }
+      else elem
     ) platform
   );
 
