From: "NewDawn0" <newdawn.v0.0+git@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 11/20] Add shredder package
Date: Fri, 13 Dec 2024 17:37:40 +0000
Message-ID: <364975.patch.480c61d16370@nixpkgs.nixlore.dev>
In-Reply-To: <364975@nixpkgs.nixlore.dev>
References: <364975@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/364975/commits/480c61d16370efe4cc3d8ddec4f67c6692d47c82
X-GitHub-Login: NewDawn0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Securely delete files
---
 pkgs/by-name/sh/shredder/package.nix | 21 +++++++++++++++++++++
 1 file changed, 21 insertions(+)
 create mode 100644 pkgs/by-name/sh/shredder/package.nix

diff --git a/pkgs/by-name/sh/shredder/package.nix b/pkgs/by-name/sh/shredder/package.nix
new file mode 100644
index 000000000000..fa559ec38a10
--- /dev/null
+++ b/pkgs/by-name/sh/shredder/package.nix
@@ -0,0 +1,21 @@
+{
+  buildGoModule,
+  fetchFromGitHub,
+  lib,
+}:
+buildGoModule {
+  name = "shredder";
+  src = fetchFromGitHub {
+    owner = "NewDawn0";
+    repo = "shredder";
+    rev = "5b5dd3506e0917341105b57edd98851a69dd5935";
+    hash = "sha256-T/IVEutcEnMkMHiM2KEp4d8UzA06xsYbeMvRnBj2Me8=";
+  };
+  vendorHash = null;
+  meta = with lib; {
+    description = "Secure file deletion for the paranoid ones";
+    homepage = "https://github.com/NewDawn0/shredder";
+    maintainers = with maintainers; [NewDawn0];
+    license = licenses.mit;
+  };
+}
