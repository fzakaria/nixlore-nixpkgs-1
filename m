From: "Zak B. Elep" <zakame@zakame.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] taoup: 1.21 -> 1.1.23
Date: Thu, 24 Oct 2024 19:07:33 +0000
Message-ID: <350998.patch.bd9e18e31913@nixpkgs.nixlore.dev>
In-Reply-To: <350998@nixpkgs.nixlore.dev>
References: <350998@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/350998/commits/bd9e18e31913adaaa863bd4058adb78b150000b0
X-GitHub-Login: zakame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/misc/taoup/default.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/tools/misc/taoup/default.nix b/pkgs/tools/misc/taoup/default.nix
index cdf0b9518c4f..6b1f0778e3ee 100644
--- a/pkgs/tools/misc/taoup/default.nix
+++ b/pkgs/tools/misc/taoup/default.nix
@@ -4,13 +4,13 @@ let
 in
 stdenv.mkDerivation rec {
   pname = "taoup";
-  version = "1.21";
+  version = "1.1.23";
 
   src = fetchFromGitHub {
     owner = "globalcitizen";
     repo = "taoup";
     rev = "v${version}";
-    hash = "sha256-UHo3c+DQn77CJONy/QXM55rpIdhVkJbhR82tqmUltPQ=";
+    hash = "sha256-9J46fKyeSZW71r67R8y9KVPeCH8fn27hOk/XpusqGmk=";
   };
 
   buildInputs = [ rubyEnv bash ncurses ];
@@ -30,7 +30,7 @@ stdenv.mkDerivation rec {
      --subst-var-by pname taoup
     substituteInPlace taoup-fortune \
       --subst-var-by out $out \
-      --replace "/bin/bash" "${bash}/bin/bash"
+      --replace-fail "/bin/bash" "${bash}/bin/bash"
   '';
 
   dontConfigure = true;
@@ -48,7 +48,7 @@ stdenv.mkDerivation rec {
     EOF
     chmod +x $out/bin/taoup
 
-    # Populate the cache created by cachedir.patch above
+    # Populate the cache created by cachefile.patch above
     $out/bin/taoup > $out/lib/taoup/cache
 
     cp taoup-fortune $out/bin
