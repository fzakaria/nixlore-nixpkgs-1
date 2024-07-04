From: "Ignacio Marmolejo" <ignacio.marmolejo@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] bruno: fix css issue with patch file
Date: Thu, 04 Jul 2024 23:08:39 +0000
Message-ID: <324697.patch.ac48770c383e@nixpkgs.nixlore.dev>
In-Reply-To: <324697@nixpkgs.nixlore.dev>
References: <324697@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/324697/commits/ac48770c383ec6642156359b1fa81d4e00053118
X-GitHub-Login: alienman5k
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/br/bruno/package.nix            |  5 +++
 pkgs/by-name/br/bruno/scroll-width-fix.patch | 38 ++++++++++++++++++++
 2 files changed, 43 insertions(+)
 create mode 100644 pkgs/by-name/br/bruno/scroll-width-fix.patch

diff --git a/pkgs/by-name/br/bruno/package.nix b/pkgs/by-name/br/bruno/package.nix
index 6c2e418b0f95..a9b069215777 100644
--- a/pkgs/by-name/br/bruno/package.nix
+++ b/pkgs/by-name/br/bruno/package.nix
@@ -73,6 +73,11 @@ buildNpmPackage' rec {
     })
   ];
 
+  patches = [
+    # Workaround to fix css issue in bruno due to electron difference between Nix and mainstream. https://github.com/NixOS/nixpkgs/pull/324697
+    ./scroll-width-fix.patch
+  ];
+
   postPatch = ''
     substituteInPlace scripts/build-electron.sh \
       --replace-fail 'if [ "$1" == "snap" ]; then' 'exit 0; if [ "$1" == "snap" ]; then'
diff --git a/pkgs/by-name/br/bruno/scroll-width-fix.patch b/pkgs/by-name/br/bruno/scroll-width-fix.patch
new file mode 100644
index 000000000000..c445619e816f
--- /dev/null
+++ b/pkgs/by-name/br/bruno/scroll-width-fix.patch
@@ -0,0 +1,38 @@
+diff --git a/packages/bruno-app/src/globalStyles.js b/packages/bruno-app/src/globalStyles-darwin.js
+index 78c81b8..af4ae6b 100644
+--- a/packages/bruno-app/src/globalStyles.js
++++ b/packages/bruno-app/src/globalStyles-darwin.js
+@@ -163,32 +163,6 @@ const GlobalStyle = createGlobalStyle`
+   }
+ 
+ 
+-  // scrollbar styling
+-  // the below media query target non-macos devices
+-  // (macos scrollbar styling is the ideal style reference)
+-  @media not all and (pointer: coarse) {
+-    * {
+-      scrollbar-width: thin;
+-      scrollbar-color: ${(props) => props.theme.scrollbar.color};
+-    }
+-    
+-    *::-webkit-scrollbar {
+-      width: 5px;
+-    }
+-    
+-    *::-webkit-scrollbar-track {
+-      background: transparent;
+-      border-radius: 5px;
+-    }
+-    
+-    *::-webkit-scrollbar-thumb {
+-      background-color: ${(props) => props.theme.scrollbar.color};
+-      border-radius: 14px;
+-      border: 3px solid ${(props) => props.theme.scrollbar.color};
+-    }
+-  }
+-
+-
+   // codemirror
+   .CodeMirror {
+     .cm-variable-valid {
+
