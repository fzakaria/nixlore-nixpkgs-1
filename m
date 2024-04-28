From: "Felix Buehler" <account@buehler.rocks>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos-option: fix self inclusive src
Date: Sun, 28 Apr 2024 21:29:21 +0000
Message-ID: <307564.patch.7a2b30600177@nixpkgs.nixlore.dev>
In-Reply-To: <307564@nixpkgs.nixlore.dev>
References: <307564@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/307564/commits/7a2b30600177edba20668ccc88cf5bcfa131ca61
X-GitHub-Login: Stunkymonkey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/nix/nixos-option/default.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/tools/nix/nixos-option/default.nix b/pkgs/tools/nix/nixos-option/default.nix
index 37018ac25a0b..d6cfc630d6e3 100644
--- a/pkgs/tools/nix/nixos-option/default.nix
+++ b/pkgs/tools/nix/nixos-option/default.nix
@@ -10,7 +10,10 @@
 stdenv.mkDerivation {
   name = "nixos-option";
 
-  src = ./.;
+  src = lib.fileset.toSource {
+    root = ./.;
+    fileset = lib.fileset.fileFilter (file: file.name != "default.nix") ./.;
+  };
   postInstall = ''
     installManPage ${./nixos-option.8}
   '';
