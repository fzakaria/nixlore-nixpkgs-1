From: "Johannes Kirschbauer" <hsjobeki@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] lib/types: make pattern of strMatching accessible
Date: Tue, 22 Oct 2024 11:42:04 +0000
Message-ID: <350467.patch.ad7b2f343896@nixpkgs.nixlore.dev>
In-Reply-To: <350467@nixpkgs.nixlore.dev>
References: <350467@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/350467/commits/ad7b2f343896360eb8ac9fd8815304758356750a
X-GitHub-Login: hsjobeki
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 lib/types.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/lib/types.nix b/lib/types.nix
index 6c4a66c4e3c0..5da3580c17b0 100644
--- a/lib/types.nix
+++ b/lib/types.nix
@@ -443,6 +443,11 @@ rec {
       descriptionClass = "noun";
       check = x: str.check x && builtins.match pattern x != null;
       inherit (str) merge;
+      functor = defaultFunctor "strMatching" // {
+        type = payload: strMatching payload.pattern;
+        payload = { inherit pattern; };
+        binOp = lhs: rhs: if lhs == rhs then lhs else null;
+      };
     };
 
     # Merge multiple definitions by concatenating them (with the given
