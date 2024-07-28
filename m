From: "pinage404" <pinage404@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] masklint: init at 0.3.0
Date: Sun, 28 Jul 2024 13:22:10 +0000
Message-ID: <330647.patch.8d0814b1102a@nixpkgs.nixlore.dev>
In-Reply-To: <330647@nixpkgs.nixlore.dev>
References: <330647@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/330647/commits/8d0814b1102a36201ba36b349ad1a82600a7116b
X-GitHub-Login: pinage404
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ma/masklint/package.nix | 30 ++++++++++++++++++++++++++++
 1 file changed, 30 insertions(+)
 create mode 100644 pkgs/by-name/ma/masklint/package.nix

diff --git a/pkgs/by-name/ma/masklint/package.nix b/pkgs/by-name/ma/masklint/package.nix
new file mode 100644
index 000000000000..2d039fb27dbd
--- /dev/null
+++ b/pkgs/by-name/ma/masklint/package.nix
@@ -0,0 +1,30 @@
+{
+  lib,
+  rustPlatform,
+  fetchFromGitHub,
+}:
+
+let
+  version = "0.3.0";
+in
+rustPlatform.buildRustPackage {
+  pname = "masklint";
+  inherit version;
+
+  src = fetchFromGitHub {
+    owner = "brumhard";
+    repo = "masklint";
+    rev = "v${version}";
+    hash = "sha256-Dku2pDUCblopHtoj6viUqHVpVH5GDApp+QLjor38j7g=";
+  };
+
+  cargoHash = "sha256-dbcz66t9fLhFjFkDMQ6VJmKa/lI/x2J7sHbguamA4Pw=";
+
+  meta = {
+    description = "Lint your mask targets";
+    homepage = "https://github.com/brumhard/masklint";
+    license = lib.licenses.mit;
+    maintainers = [ lib.maintainers.pinage404 ];
+    mainProgram = "masklint";
+  };
+}
