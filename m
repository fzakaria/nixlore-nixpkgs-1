From: "Robert Hensing" <robert@roberthensing.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 12/13] hello.src: Restore
Date: Sun, 17 Mar 2024 21:58:33 +0000
Message-ID: <296769.patch.5e36866e386c@nixpkgs.nixlore.dev>
In-Reply-To: <296769@nixpkgs.nixlore.dev>
References: <296769@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/296769/commits/5e36866e386cee3b4f5e318a9017081cd358129b
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/he/hello/package.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/by-name/he/hello/package.nix b/pkgs/by-name/he/hello/package.nix
index d26b31a739e8..8f7b7b85a3ef 100644
--- a/pkgs/by-name/he/hello/package.nix
+++ b/pkgs/by-name/he/hello/package.nix
@@ -46,6 +46,11 @@ mkPackage (
 
           run = callPackage ./test.nix { hello = this.public; };
         };
+        # Other packages and tests expect to reuse our src
+        /**
+          Fetched sources of GNU hello
+        */
+        inherit (this.setup) src;
       };
 
       meta = {
