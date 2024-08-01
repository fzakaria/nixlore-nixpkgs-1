From: "Nick Cao" <nickcao@nichi.co>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/6] ada: init at 2.9.0
Date: Thu, 01 Aug 2024 00:03:08 +0000
Message-ID: <331396.patch.e6aaa4a4b8cf@nixpkgs.nixlore.dev>
In-Reply-To: <331396@nixpkgs.nixlore.dev>
References: <331396@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/331396/commits/e6aaa4a4b8cf00c63d358c90193c1bae247d6056
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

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
