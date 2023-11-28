From: "matthewcroughan" <matt@croughan.sh>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] sml: init at 1.1.9
Date: Tue, 28 Nov 2023 16:10:29 +0000
Message-ID: <270685.patch.579f4e9837a7@nixpkgs.nixlore.dev>
In-Reply-To: <270685@nixpkgs.nixlore.dev>
References: <270685@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/270685/commits/579f4e9837a729e4f016e68505496953d8be58a0
X-GitHub-Login: MatthewCroughan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sm/sml/package.nix | 30 ++++++++++++++++++++++++++++++
 1 file changed, 30 insertions(+)
 create mode 100644 pkgs/by-name/sm/sml/package.nix

diff --git a/pkgs/by-name/sm/sml/package.nix b/pkgs/by-name/sm/sml/package.nix
new file mode 100644
index 000000000000..1911c21bd870
--- /dev/null
+++ b/pkgs/by-name/sm/sml/package.nix
@@ -0,0 +1,30 @@
+{ lib
+, stdenv
+, fetchFromGitHub
+, cmake
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "sml";
+  version = "1.1.9";
+
+  src = fetchFromGitHub {
+    owner = "boost-ext";
+    repo = "sml";
+    rev = "v${finalAttrs.version}";
+    hash = "sha256-RYgSpnsmgZybpkJALIzxpkDRfe9QF2FHG+nA3msFaK0=";
+  };
+
+  nativeBuildInputs = [
+    cmake
+  ];
+
+  meta = with lib; {
+    description = "SML: C++14 State Machine Library";
+    homepage = "https://github.com/boost-ext/sml";
+    license = licenses.boost;
+    maintainers = with maintainers; [ matthewcroughan ];
+    platforms = platforms.all;
+  };
+})
+
