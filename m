From: "Elise Amber Katze" <git@katze.sh>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] sold: init at 0-unstable-2024-02-22
Date: Thu, 21 Mar 2024 15:13:30 +0000
Message-ID: <297741.patch.3dc429a5f92e@nixpkgs.nixlore.dev>
In-Reply-To: <297741@nixpkgs.nixlore.dev>
References: <297741@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/297741/commits/3dc429a5f92ea724cbfcf686771a981a00c9a242
X-GitHub-Login: EliseZeroTwo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/so/sold/package.nix | 32 ++++++++++++++++++++++++++++++++
 1 file changed, 32 insertions(+)
 create mode 100644 pkgs/by-name/so/sold/package.nix

diff --git a/pkgs/by-name/so/sold/package.nix b/pkgs/by-name/so/sold/package.nix
new file mode 100644
index 000000000000..c66e12223362
--- /dev/null
+++ b/pkgs/by-name/so/sold/package.nix
@@ -0,0 +1,32 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  cmake,
+  openssl,
+}:
+
+stdenv.mkDerivation rec {
+  pname = "sold";
+  version = "0-unstable-2024-02-22";
+
+  src = fetchFromGitHub {
+    owner = "bluewhalesystems";
+    repo = pname;
+    rev = "a52e8b37661562c866a579ab1164f94694f479a5";
+    sha256 = "0iyrgz0ay2453rqrlvxsrla0998l8yq6q3xyqqw5icfvh05ld8i8";
+  };
+
+  buildInputs = [ openssl ];
+  nativeBuildInputs = [ cmake ];
+  enableParallelBuilding = true;
+
+  meta = {
+    description = "A fork of mold, a faster drop-in replacement for existing Unix linkers, with support for iOS and MacOS";
+    license = lib.licenses.mit;
+    homepage = "https://github.com/bluewhalesystems/sold";
+    maintainers = with lib.maintainers; [ elise ];
+    platforms = lib.platforms.all;
+    mainProgram = "ld64.sold";
+  };
+}
