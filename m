From: "Andrey Donets" <donets.andre@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] spoof-dpi: init at 0.10.4
Date: Sat, 03 Aug 2024 12:08:28 +0000
Message-ID: <331972.patch.b0dddd994ce5@nixpkgs.nixlore.dev>
In-Reply-To: <331972@nixpkgs.nixlore.dev>
References: <331972@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/331972/commits/b0dddd994ce50f0fc5fd1b2d5b9841981d4811c3
X-GitHub-Login: Ligthiago
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sp/spoof-dpi/package.nix | 32 +++++++++++++++++++++++++++
 1 file changed, 32 insertions(+)
 create mode 100644 pkgs/by-name/sp/spoof-dpi/package.nix

diff --git a/pkgs/by-name/sp/spoof-dpi/package.nix b/pkgs/by-name/sp/spoof-dpi/package.nix
new file mode 100644
index 000000000000..c2d0f929cdaf
--- /dev/null
+++ b/pkgs/by-name/sp/spoof-dpi/package.nix
@@ -0,0 +1,32 @@
+{
+  lib,
+  buildGoModule,
+  fetchFromGitHub,
+}:
+
+buildGoModule rec {
+  pname = "spoof-dpi";
+  version = "0.10.4";
+
+  src = fetchFromGitHub {
+    owner = "xvzc";
+    repo = "SpoofDPI";
+    rev = "refs/tags/v${version}";
+    hash = "sha256-I93XhIrdCXmoiG6u617toFaB1YALMK8jabCGTp3u4os=";
+  };
+
+  vendorHash = "sha256-kmp+8MMV1AHaSvLnvYL17USuv7xa3NnsCyCbqq9TvYE=";
+
+  ldflags = [
+    "-s"
+    "-w"
+  ];
+
+  meta = {
+    description = "Simple and fast anti-censorship tool written in Go";
+    homepage = "https://github.com/xvzc/SpoofDPI";
+    license = lib.licenses.asl20;
+    maintainers = with lib.maintainers; [ Ligthiago ];
+    mainProgram = "spoof-dpi";
+  };
+}
