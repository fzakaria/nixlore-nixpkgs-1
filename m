From: "Hugo Lageneste" <hugo.lageneste@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] oh-my-fish: revert part
Date: Sun, 17 Mar 2024 19:23:27 +0000
Message-ID: <296732.patch.718823a6a370@nixpkgs.nixlore.dev>
In-Reply-To: <296732@nixpkgs.nixlore.dev>
References: <296732@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/296732/commits/718823a6a3703d859e5737a5f9e0a881f257eabb
X-GitHub-Login: hugolgst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/oh/oh-my-fish/omf-install | 4 ++--
 pkgs/by-name/oh/oh-my-fish/package.nix | 2 +-
 2 files changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/oh/oh-my-fish/omf-install b/pkgs/by-name/oh/oh-my-fish/omf-install
index 0b8be218e38a..36cc440e13a0 100644
--- a/pkgs/by-name/oh/oh-my-fish/omf-install
+++ b/pkgs/by-name/oh/oh-my-fish/omf-install
@@ -1,6 +1,6 @@
 #!@runtimeShell@
 
 @fish@/bin/fish \
-    @OMF@/share/oh-my-fish/bin/install \
+    @omf@/share/oh-my-fish/bin/install \
     --noninteractive \
-    --offline=@OMF@/share/oh-my-fish
+    --offline=@omf@/share/oh-my-fish
diff --git a/pkgs/by-name/oh/oh-my-fish/package.nix b/pkgs/by-name/oh/oh-my-fish/package.nix
index ff6d0a69b321..8372ead17ef2 100644
--- a/pkgs/by-name/oh/oh-my-fish/package.nix
+++ b/pkgs/by-name/oh/oh-my-fish/package.nix
@@ -39,7 +39,7 @@ stdenv.mkDerivation (finalAttrs: {
     cp -v ${substituteAll {
       name = "omf-install";
       src = ./omf-install;
-      OMF = placeholder "out";
+      omf = placeholder "out";
       inherit fish runtimeShell;
     }} $out/bin/omf-install
 
