From: "AsbjornOlling" <asbjornolling@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] emocli: init at 1.0.0
Date: Sat, 11 Nov 2023 19:31:09 +0000
Message-ID: <266900.patch.1c37d53709c5@nixpkgs.nixlore.dev>
In-Reply-To: <266900@nixpkgs.nixlore.dev>
References: <266900@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/266900/commits/1c37d53709c567cedb041912d595e5ff406f3da7
X-GitHub-Login: AsbjornOlling
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/em/emocli/package.nix | 25 +++++++++++++++++++++++++
 1 file changed, 25 insertions(+)
 create mode 100644 pkgs/by-name/em/emocli/package.nix

diff --git a/pkgs/by-name/em/emocli/package.nix b/pkgs/by-name/em/emocli/package.nix
new file mode 100644
index 000000000000..7809ba7673c7
--- /dev/null
+++ b/pkgs/by-name/em/emocli/package.nix
@@ -0,0 +1,25 @@
+{ lib, nimPackages, fetchFromGitLab, unicode-emoji }:
+
+nimPackages.buildNimPackage rec {
+  pname = "emocli";
+  version = "1.0.0";
+  src = fetchFromGitLab {
+    owner = "AsbjornOlling";
+    repo = "emocli";
+    rev = "v${version}";
+    hash = "sha256-yJu+8P446gzRFOi9/+TcN8AKL0jKHUxhOvi/HXNWL1A=";
+  };
+  nimFlags = [
+    "-d:release"
+    "--maxLoopIterationsVM:1000000000"
+  ];
+  doCheck = true;
+  env.EMOCLI_DATAFILE = "${unicode-emoji}/share/unicode/emoji/emoji-test.txt";
+  meta = with lib; {
+    homepage = "https://gitlab.com/AsbjornOlling/emocli";
+    description = "The emoji picker for your command line";
+    license = licenses.eupl12;
+    maintainers = with maintainers; [ asbjornolling ];
+    mainProgram = "emocli";
+  };
+}
