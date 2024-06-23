From: "Robert Scott" <code@humanleg.org.uk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 02/11] meson: disable pie hardening flag on darwin
Date: Sun, 23 Jun 2024 16:13:20 +0000
Message-ID: <321994.patch.7f369d470899@nixpkgs.nixlore.dev>
In-Reply-To: <321994@nixpkgs.nixlore.dev>
References: <321994@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/321994/commits/7f369d470899347b6cdb8684ad553cdb10d2bb5d
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/me/meson/package.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/by-name/me/meson/package.nix b/pkgs/by-name/me/meson/package.nix
index 22bbc1c2fbc3..8b7efe104808 100644
--- a/pkgs/by-name/me/meson/package.nix
+++ b/pkgs/by-name/me/meson/package.nix
@@ -84,6 +84,10 @@ python3.pkgs.buildPythonApplication rec {
     libxcrypt
   ];
 
+  hardeningDisable = lib.optionals stdenv.isDarwin [
+    "pie"
+  ];
+
   nativeBuildInputs = [ installShellFiles ];
 
   nativeCheckInputs = [
