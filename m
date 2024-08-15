From: "Valentin Brandl" <mail@vbrandl.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] set proper version
Date: Thu, 15 Aug 2024 12:37:21 +0000
Message-ID: <334848.patch.365cac9aea92@nixpkgs.nixlore.dev>
In-Reply-To: <334848@nixpkgs.nixlore.dev>
References: <334848@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/334848/commits/365cac9aea92e51688e89faed2c2803b838dc133
X-GitHub-Login: vbrandl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/te/tea/package.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/by-name/te/tea/package.nix b/pkgs/by-name/te/tea/package.nix
index f9d895102b8e..00faa35624e8 100644
--- a/pkgs/by-name/te/tea/package.nix
+++ b/pkgs/by-name/te/tea/package.nix
@@ -30,6 +30,10 @@ buildGoModule rec {
     mainProgram = "tea";
   };
 
+  ldflags = [
+    "-X code.gitea.io/tea/cmd.Version=${version}"
+  ];
+
   nativeBuildInputs = [ installShellFiles ];
 
   postInstall = ''
