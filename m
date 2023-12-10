From: "David Cox" <david@integrated-reasoning.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] highs: init at 1.6.0
Date: Sun, 10 Dec 2023 07:10:06 +0000
Message-ID: <273289.patch.4c7f26920eae@nixpkgs.nixlore.dev>
In-Reply-To: <273289@nixpkgs.nixlore.dev>
References: <273289@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/273289/commits/4c7f26920eaef86a629aa11b87d267285173ed29
X-GitHub-Login: david-r-cox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/hi/highs/package.nix | 31 +++++++++++++++++++++++++++++++
 1 file changed, 31 insertions(+)
 create mode 100644 pkgs/by-name/hi/highs/package.nix

diff --git a/pkgs/by-name/hi/highs/package.nix b/pkgs/by-name/hi/highs/package.nix
new file mode 100644
index 000000000000..ac986a91dba1
--- /dev/null
+++ b/pkgs/by-name/hi/highs/package.nix
@@ -0,0 +1,31 @@
+{ lib
+, stdenv
+, cmake
+, fetchFromGitHub
+}:
+
+stdenv.mkDerivation rec {
+  pname = "highs";
+  version = "1.6.0";
+
+  src = fetchFromGitHub {
+    owner = "ERGO-Code";
+    repo = "HiGHS";
+    rev = "v${version}";
+    hash = "sha256-Wa5ivUJk0t58FhZD0zy0zxHHj4/p8e9WcxXwu5zenxI=";
+  };
+
+  nativeBuildInputs = [
+    cmake
+  ];
+
+  doCheck = true;
+
+  meta = with lib; {
+    description = "High performance serial and parallel linear solver";
+    homepage = "https://www.highs.dev";
+    license = with licenses; [ mit ];
+    maintainers = with maintainers; [ david-r-cox ];
+    mainProgram = "highs";
+  };
+}
