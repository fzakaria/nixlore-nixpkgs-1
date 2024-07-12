From: "Drewry Pope" <drewrypope@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 057/100] shebang
Date: Fri, 12 Jul 2024 05:43:28 +0000
Message-ID: <326475.patch.7ba056703a1e@nixpkgs.nixlore.dev>
In-Reply-To: <326475@nixpkgs.nixlore.dev>
References: <326475@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/326475/commits/7ba056703a1e66fab566ddbe707a7c1e40879f2e
X-GitHub-Login: dezren39
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/wr/wrangler/package.nix | 3 +--
 1 file changed, 1 insertion(+), 2 deletions(-)

diff --git a/pkgs/by-name/wr/wrangler/package.nix b/pkgs/by-name/wr/wrangler/package.nix
index 9e8ba3e5eb73..322a7f1fe40d 100644
--- a/pkgs/by-name/wr/wrangler/package.nix
+++ b/pkgs/by-name/wr/wrangler/package.nix
@@ -56,7 +56,7 @@ in
 
   # this was taken from a previous script which was generated somehow
   wranglerScript = pkgs.writeText "wrangler" ''
-        #!/bin/sh
+        #!${pkgs.bash}/bin/sh
         basedir=$(dirname "$(echo "$0" | sed -e 's,\\,/,g')")
 
         case `uname` in
@@ -95,7 +95,6 @@ in
     cp -r packages/workers-tsconfig $out/lib/packages
     cp $wranglerScript $out/bin/wrangler
     chmod a+x $out/bin/wrangler
-    substituteInPlace $out/bin/wrangler --replace-warn /bin/sh ${pkgs.bash}/bin/sh
     substituteInPlace $out/bin/wrangler --replace-warn WRANGLER_PATH $out
   '';
   passthru.updateScript = ./update.sh;
