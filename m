From: "tretinha" <gustavo@tretinha.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] bashtop: init at 0.9.25
Date: Wed, 01 Nov 2023 22:01:26 +0000
Message-ID: <264894.patch.afbd9d901d86@nixpkgs.nixlore.dev>
In-Reply-To: <264894@nixpkgs.nixlore.dev>
References: <264894@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/264894/commits/afbd9d901d86dd217523d96f6b95a46911a68e93
X-GitHub-Login: tretinha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ba/bashtop/package.nix | 26 ++++++++++++++++++++++++++
 1 file changed, 26 insertions(+)
 create mode 100644 pkgs/by-name/ba/bashtop/package.nix

diff --git a/pkgs/by-name/ba/bashtop/package.nix b/pkgs/by-name/ba/bashtop/package.nix
new file mode 100644
index 000000000000..6ffb128de953
--- /dev/null
+++ b/pkgs/by-name/ba/bashtop/package.nix
@@ -0,0 +1,26 @@
+{
+  stdenv,
+  lib,
+  fetchFromGitHub
+}:
+
+stdenv.mkDerivation {
+  pname = "bashtop";
+  version = "0.9.25";
+
+  src = fetchFromGitHub {
+    owner = "aristocratos";
+    repo = "bashtop";
+    rev = "v0.9.25";
+    hash = "sha256-ewR1Z9z6GQfSFknTaqhsk8NKiSDXBdkVjP4sX7fJ1B4=";
+  };
+
+  installFlags = [ "PREFIX=${placeholder "out"}" ];
+
+  meta = with lib; {
+    homepage = "https://github.com/aristocratos/bashtop";
+    license = licenses.asl20;
+    platforms = platforms.linux;
+    maintainers = [ maintainers.tretinha ];
+  };
+}
