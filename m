From: "NewDawn0" <newdawn.v0.0+git@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 04/20] Add note package
Date: Fri, 13 Dec 2024 17:37:33 +0000
Message-ID: <364975.patch.62f8c18e89b8@nixpkgs.nixlore.dev>
In-Reply-To: <364975@nixpkgs.nixlore.dev>
References: <364975@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/364975/commits/62f8c18e89b83de28641439f161de60735e5954a
X-GitHub-Login: NewDawn0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Note a temporary note taking tool
---
 pkgs/by-name/no/note/package.nix | 25 +++++++++++++++++++++++++
 1 file changed, 25 insertions(+)
 create mode 100644 pkgs/by-name/no/note/package.nix

diff --git a/pkgs/by-name/no/note/package.nix b/pkgs/by-name/no/note/package.nix
new file mode 100644
index 000000000000..c230c44bd542
--- /dev/null
+++ b/pkgs/by-name/no/note/package.nix
@@ -0,0 +1,25 @@
+{
+  buildGoModule,
+  fetchFromGitHub,
+  lib,
+}:
+buildGoModule {
+  name = "note";
+  version = "1.0.0";
+
+  src = fetchFromGitHub {
+    owner = "NewDawn0";
+    repo = "note";
+    rev = "e1876e4c7aec769ea3b3296d7df25175ba899652";
+    hash = "sha256-mdQjtXRxh5oCz0ThsnnsujcO97yu0K8TaX6jefOpR6g=";
+  };
+
+  vendorHash = "sha256-kzMvksDjhqKlHvBwl0spOApFKHKM7lm0WG2hifP6+Ro=";
+
+  meta = with lib; {
+    description = "A tool for taking temporary notes";
+    homepage = "https://github.com/NewDawn0/note";
+    maintainers = with maintainers; [NewDawn0];
+    license = licenses.mit;
+  };
+}
