From: "Kevin J Hoerr" <kjhoerr@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] bash-language-server: Add shellcheck to bin path
Date: Wed, 31 Jan 2024 01:52:57 +0000
Message-ID: <285146.patch.b10b9598278e@nixpkgs.nixlore.dev>
In-Reply-To: <285146@nixpkgs.nixlore.dev>
References: <285146@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/285146/commits/b10b9598278efd76b7219e01eed6096d125790d8
X-GitHub-Login: kjhoerr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/node-packages/overrides.nix | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/pkgs/development/node-packages/overrides.nix b/pkgs/development/node-packages/overrides.nix
index 502c204f1459..2e00bfeb5ed2 100644
--- a/pkgs/development/node-packages/overrides.nix
+++ b/pkgs/development/node-packages/overrides.nix
@@ -40,6 +40,14 @@ final: prev: {
     };
   };
 
+  bash-language-server = prev.bash-language-server.override {
+    nativeBuildInputs = [ pkgs.buildPackages.makeWrapper ];
+    postInstall = ''
+      wrapProgram "$out/bin/bash-language-server" \
+        --prefix PATH : ${lib.makeBinPath [ pkgs.shellcheck ]}
+    '';
+  };
+
   bower2nix = prev.bower2nix.override {
     nativeBuildInputs = [ pkgs.buildPackages.makeWrapper ];
     postInstall = ''
