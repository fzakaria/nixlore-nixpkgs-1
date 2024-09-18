From: "Nick Cao" <nickcao@nichi.co>
To: nixpkgs@nixlore.dev
Subject: [PATCH 14/39] ada: init at 2.9.0
Date: Wed, 18 Sep 2024 12:11:17 +0000
Message-ID: <342783.patch.ff5bec1c6307@nixpkgs.nixlore.dev>
In-Reply-To: <342783@nixpkgs.nixlore.dev>
References: <342783@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/342783/commits/ff5bec1c6307bfa75a7cedb24bfa10979a550a36
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit e6aaa4a4b8cf00c63d358c90193c1bae247d6056)
---
 pkgs/by-name/ad/ada/package.nix | 37 +++++++++++++++++++++++++++++++++
 1 file changed, 37 insertions(+)
 create mode 100644 pkgs/by-name/ad/ada/package.nix

diff --git a/pkgs/by-name/ad/ada/package.nix b/pkgs/by-name/ad/ada/package.nix
new file mode 100644
index 000000000000..dfa948903bc0
--- /dev/null
+++ b/pkgs/by-name/ad/ada/package.nix
@@ -0,0 +1,37 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  cmake,
+}:
+
+stdenv.mkDerivation rec {
+  pname = "ada";
+  version = "2.9.0";
+
+  src = fetchFromGitHub {
+    owner = "ada-url";
+    repo = "ada";
+    rev = "v${version}";
+    hash = "sha256-1p9qe7n9dAzJ2opxfBsGXv9IeRdXraHVm7MBXr+QVbQ=";
+  };
+
+  nativeBuildInputs = [ cmake ];
+
+  cmakeFlags = [
+    # uses CPM that requires network access
+    (lib.cmakeBool "ADA_TOOLS" false)
+    (lib.cmakeBool "ADA_TESTING" false)
+  ];
+
+  meta = {
+    description = "WHATWG-compliant and fast URL parser written in modern C";
+    homepage = "https://github.com/ada-url/ada";
+    license = with lib.licenses; [
+      asl20
+      mit
+    ];
+    maintainers = with lib.maintainers; [ nickcao ];
+    platforms = lib.platforms.all;
+  };
+}
