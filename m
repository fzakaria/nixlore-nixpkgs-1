From: "Anton Mosich" <anton@mosich.at>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] addr-book-combine: init at 0-unstable-2022-12-14
Date: Fri, 13 Dec 2024 12:20:14 +0000
Message-ID: <364890.patch.f5125251a726@nixpkgs.nixlore.dev>
In-Reply-To: <364890@nixpkgs.nixlore.dev>
References: <364890@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/364890/commits/f5125251a7268217c9c21ad41af398d81e0d78eb
X-GitHub-Login: antonmosich
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Ethan Carter Edwards <ethan@ethancedwards.com>
---
 pkgs/by-name/ad/addr-book-combine/package.nix | 32 +++++++++++++++++++
 1 file changed, 32 insertions(+)
 create mode 100644 pkgs/by-name/ad/addr-book-combine/package.nix

diff --git a/pkgs/by-name/ad/addr-book-combine/package.nix b/pkgs/by-name/ad/addr-book-combine/package.nix
new file mode 100644
index 000000000000..23f69f5e24d7
--- /dev/null
+++ b/pkgs/by-name/ad/addr-book-combine/package.nix
@@ -0,0 +1,32 @@
+{
+  lib,
+  buildGoModule,
+  fetchFromSourcehut,
+  nix-update-script,
+}:
+buildGoModule {
+  pname = "addr-book-combine";
+  version = "0-unstable-2022-12-14";
+
+  src = fetchFromSourcehut {
+    owner = "~jcc";
+    repo = "addr-book-combine";
+    rev = "11696f4726b981c774ad1d4858f1a935ac71e9ac";
+    hash = "sha256-SENur3p5LxMNnjo/+qiVdrEs+i+rI1PT1wYYdLLqWrg=";
+  };
+
+  vendorHash = null;
+
+  passthru.updateScript = nix-update-script {
+    extraArgs = [ "--version=branch" ];
+  };
+
+  meta = {
+    description = "Combine multiple aerc-style address books into a single address book";
+    homepage = "https://jasoncarloscox.com/creations/addr-book-combine/";
+    downloadPage = "https://git.sr.ht/~jcc/addr-book-combine";
+    license = lib.licenses.gpl3Only;
+    mainProgram = "addr-book-combine";
+    maintainers = with lib.maintainers; [ antonmosich ];
+  };
+}
