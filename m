From: "PAEPCKE, Michael" <git@paepcke.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] certinfo-go: init at 0.1.36
Date: Sun, 20 Oct 2024 07:58:35 +0000
Message-ID: <349962.patch.44ad7f3fe09f@nixpkgs.nixlore.dev>
In-Reply-To: <349962@nixpkgs.nixlore.dev>
References: <349962@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/349962/commits/44ad7f3fe09f256ea3aa1b43d37644b0b7e73a5d
X-GitHub-Login: paepckehh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ce/certinfo-go/package.nix | 33 +++++++++++++++++++++++++
 1 file changed, 33 insertions(+)
 create mode 100644 pkgs/by-name/ce/certinfo-go/package.nix

diff --git a/pkgs/by-name/ce/certinfo-go/package.nix b/pkgs/by-name/ce/certinfo-go/package.nix
new file mode 100644
index 000000000000..d95f0f6838b8
--- /dev/null
+++ b/pkgs/by-name/ce/certinfo-go/package.nix
@@ -0,0 +1,33 @@
+{
+  lib,
+  buildGoModule,
+  fetchFromGitHub,
+}:
+
+buildGoModule rec {
+  pname = "certinfo-go";
+  version = "0.1.36";
+
+  src = fetchFromGitHub {
+    owner = "paepckehh";
+    repo = "certinfo";
+    rev = "refs/tags/v${version}";
+    hash = "sha256-ySXp5dPdGhBEbo9uvCsINCufhm9j/dIX0Jn+Ou73NjM=";
+  };
+
+  vendorHash = "sha256-wrz33FSBz4Kg9aYCj7/Pq07bP73MV9iSQKc3X39OkHc=";
+
+  ldflags = [
+    "-s"
+    "-w"
+  ];
+
+  meta = {
+    changelog = "https://github.com/paepckehh/certinfo/releases/tag/v${version}";
+    homepage = "https://paepcke.de/certinfo";
+    description = "Tool to analyze and troubleshoot x.509 & ssh certificates, encoded keys, ...";
+    license = lib.licenses.bsd3;
+    mainProgram = "certinfo";
+    maintainers = with lib.maintainers; [ paepcke ];
+  };
+}
