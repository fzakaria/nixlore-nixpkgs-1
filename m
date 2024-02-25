From: "Nicolas Goudry" <goudry.nicolas@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] json-search: init at 0.3.1
Date: Sun, 25 Feb 2024 17:07:11 +0000
Message-ID: <291391.patch.f7cf27ea847a@nixpkgs.nixlore.dev>
In-Reply-To: <291391@nixpkgs.nixlore.dev>
References: <291391@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/291391/commits/f7cf27ea847ac67f30ccbcf918c43c35751099c5
X-GitHub-Login: nicolas-goudry
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/js/json-search/package.nix | 45 +++++++++++++++++++++++++
 1 file changed, 45 insertions(+)
 create mode 100644 pkgs/by-name/js/json-search/package.nix

diff --git a/pkgs/by-name/js/json-search/package.nix b/pkgs/by-name/js/json-search/package.nix
new file mode 100644
index 000000000000..1e4e16598fdc
--- /dev/null
+++ b/pkgs/by-name/js/json-search/package.nix
@@ -0,0 +1,45 @@
+{ lib
+, stdenv
+, fetchFromGitHub
+, glibc
+, json_c
+, pkg-config
+}:
+
+stdenv.mkDerivation rec {
+  pname = "json-search";
+  version = "0.3.1";
+
+  src = fetchFromGitHub {
+    owner = "cosmo-ray";
+    repo = "json-search";
+    rev = version;
+    hash = "sha256-bzo1qHYY9mVUFG0s8D68Y/t4UoBDBcKEF1+tCR2zTvY=";
+  };
+
+  nativeBuildInputs = [
+    glibc
+    pkg-config
+  ];
+
+  buildInputs = [
+    json_c
+  ];
+
+  installPhase = ''
+    runHook preInstall
+
+    install -Dm755 json-search -t $out/bin
+
+    runHook postInstall
+  '';
+
+  meta = with lib; {
+    description = "Small util to search trough JSON";
+    homepage = "https://github.com/cosmo-ray/json-search";
+    license = licenses.wtfpl;
+    maintainers = with maintainers; [ nicolas-goudry ];
+    mainProgram = "json-search";
+    platforms = platforms.all;
+  };
+}
