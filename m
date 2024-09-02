From: "amuckstot30" <157274630+amuckstot30@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] postmoogle: init at 0.9.21
Date: Mon, 02 Sep 2024 10:30:49 +0000
Message-ID: <338979.patch.728043e8d709@nixpkgs.nixlore.dev>
In-Reply-To: <338979@nixpkgs.nixlore.dev>
References: <338979@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/338979/commits/728043e8d709b134451018497f6f211d0e83b3cf
X-GitHub-Login: amuckstot30
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/etkecc/postmoogle/releases/tag/v0.9.21
---
 pkgs/by-name/po/postmoogle/package.nix | 36 ++++++++++++++++++++++++++
 1 file changed, 36 insertions(+)
 create mode 100644 pkgs/by-name/po/postmoogle/package.nix

diff --git a/pkgs/by-name/po/postmoogle/package.nix b/pkgs/by-name/po/postmoogle/package.nix
new file mode 100644
index 000000000000..5e6c60aba67a
--- /dev/null
+++ b/pkgs/by-name/po/postmoogle/package.nix
@@ -0,0 +1,36 @@
+{
+  lib,
+  buildGoModule,
+  fetchFromGitHub,
+}:
+buildGoModule rec {
+  pname = "postmoogle";
+  version = "0.9.21";
+
+  src = fetchFromGitHub {
+    owner = "etkecc";
+    repo = "postmoogle";
+    rev = "refs/tags/v${version}";
+    hash = "sha256-/AuxrIvxoKb08uf4EOYXorl7vJ99KgEH9DZYLidDzI4=";
+  };
+
+  tags = [
+    "timetzdata"
+    "goolm"
+  ];
+
+  vendorHash = null;
+
+  postInstall = ''
+    mv $out/bin/cmd $out/bin/postmoogle
+  '';
+
+  meta = with lib; {
+    description = "Postmoogle is Matrix <-> Email bridge in a form of an SMTP server";
+    homepage = "https://github.com/etkecc/postmoogle";
+    changelog = "https://github.com/etkecc/postmoogle/releases/tag/v0.9.21";
+    license = licenses.agpl3Only;
+    maintainers = with maintainers; [ amuckstot30 ];
+    mainProgram = "postmoogle";
+  };
+}
