From: "arthsmn" <arth.sh@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] ctrld: init at 1.3.3
Date: Wed, 20 Dec 2023 22:10:16 +0000
Message-ID: <275730.patch.b7e63cc4cb46@nixpkgs.nixlore.dev>
In-Reply-To: <275730@nixpkgs.nixlore.dev>
References: <275730@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/275730/commits/b7e63cc4cb46a825029e086af4db666d77535d0c
X-GitHub-Login: arthsmn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ct/ctrld/package.nix | 36 +++++++++++++++++++++++++++++++
 1 file changed, 36 insertions(+)
 create mode 100644 pkgs/by-name/ct/ctrld/package.nix

diff --git a/pkgs/by-name/ct/ctrld/package.nix b/pkgs/by-name/ct/ctrld/package.nix
new file mode 100644
index 000000000000..c8cabd6bca49
--- /dev/null
+++ b/pkgs/by-name/ct/ctrld/package.nix
@@ -0,0 +1,36 @@
+{ lib
+, buildGoModule
+, fetchFromGitHub
+}:
+
+buildGoModule rec {
+  pname = "ctrld";
+  version = "1.3.3";
+
+  src = fetchFromGitHub {
+    owner = "Control-D-Inc";
+    repo = "ctrld";
+    rev = "v${version}";
+    hash = "sha256-vFXCBonJCZWFy+sKXDQ55ykFb67Sj1GdfuMtKIf4+5I=";
+  };
+
+  vendorHash = "sha256-il3jA4Dtfs1GMyL3IEgmzRDOIsKViovBqhtsvzwgafQ=";
+
+  ldflags = [
+    "-s"
+    "-w"
+    "-X=main.version=${version}"
+    "-X=main.commit=${src.rev}"
+  ];
+
+  # Tests need internet
+  doCheck = false;
+
+  meta = with lib; {
+    description = "A highly configurable, multi-protocol DNS forwarding proxy";
+    homepage = "https://github.com/Control-D-Inc/ctrld";
+    license = licenses.mit;
+    maintainers = with maintainers; [ arthsmn ];
+    mainProgram = "ctrld";
+  };
+}
