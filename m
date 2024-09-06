From: "haruki7049" <tontonkirikiri@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] lisp-format: init at 0-unstable-2022-02-17
Date: Fri, 06 Sep 2024 05:13:36 +0000
Message-ID: <339984.patch.36218ed06c6e@nixpkgs.nixlore.dev>
In-Reply-To: <339984@nixpkgs.nixlore.dev>
References: <339984@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/339984/commits/36218ed06c6e06ba273743dca51cab390c290be1
X-GitHub-Login: haruki7049
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/lisp-format/package.nix | 37 +++++++++++++++++++++++++
 1 file changed, 37 insertions(+)
 create mode 100644 pkgs/by-name/li/lisp-format/package.nix

diff --git a/pkgs/by-name/li/lisp-format/package.nix b/pkgs/by-name/li/lisp-format/package.nix
new file mode 100644
index 000000000000..3dd6cc7220c7
--- /dev/null
+++ b/pkgs/by-name/li/lisp-format/package.nix
@@ -0,0 +1,37 @@
+{
+  stdenv,
+  lib,
+  emacs,
+  fetchFromGitHub,
+}:
+
+stdenv.mkDerivation rec {
+  pname = "lisp-format";
+  version = "0-unstable-2022-02-17";
+
+  src = fetchFromGitHub {
+    owner = "eschulte";
+    repo = "lisp-format";
+    rev = "088c8f78ca41204b44f2636275517ac09a2de6a9";
+    hash = "sha256-L2Wl+UWQSiJYvzctyXrMQNViZiZ6Q5vgek1PWkIaTn4=";
+  };
+
+  buildInputs = [
+    emacs
+  ];
+
+  dontBuild = true;
+
+  installPhase = ''
+    mkdir -p $out/bin
+    install -Dm744 lisp-format $out/bin/lisp-format
+  '';
+
+  meta = {
+    platforms = [ "x86_64-linux" ];
+    description = "A tool to format lisp code";
+    homepage = "https://github.com/eschulte/lisp-format";
+    maintainers = with lib.maintainers; [ haruki7049 ];
+    license = lib.licenses.unfree;
+  };
+}
