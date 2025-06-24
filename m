From: "Vincent Fischer" <fischervincent98@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] spot-automata: init at 2.14.1
Date: Tue, 24 Jun 2025 20:08:30 +0000
Message-ID: <419673.patch.7ec5cfcdfc82@nixpkgs.nixlore.dev>
In-Reply-To: <419673@nixpkgs.nixlore.dev>
References: <419673@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/419673/commits/7ec5cfcdfc8289e2a3810e15109995f8cd30712e
X-GitHub-Login: astrobeastie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sp/spot-automata/package.nix | 31 +++++++++++++++++++++++
 1 file changed, 31 insertions(+)
 create mode 100644 pkgs/by-name/sp/spot-automata/package.nix

diff --git a/pkgs/by-name/sp/spot-automata/package.nix b/pkgs/by-name/sp/spot-automata/package.nix
new file mode 100644
index 000000000000..5290cea6a8d3
--- /dev/null
+++ b/pkgs/by-name/sp/spot-automata/package.nix
@@ -0,0 +1,31 @@
+{
+  lib,
+  stdenv,
+  fetchurl,
+  python3,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "spot-automata";
+  version = "2.14.1";
+
+  src = fetchurl {
+    url = "https://www.lrde.epita.fr/dload/spot/spot-${finalAttrs.version}.tar.gz";
+    hash = "sha256-Jd+KavTkuzrmdRWsmOPTfEMDpoLjOqpm5y10s5RZpTA=";
+  };
+
+  buildInputs = [ python3 ];
+
+  configureFlags = [
+    "--prefix=${placeholder "out"}"
+    "--enable-c++20"
+  ];
+
+  meta = {
+    description = "C++/Python LTL and ω-automata manipulation library and tools";
+    homepage = "https://spot.lre.epita.fr/";
+    maintainers = [ lib.maintainers.astrobeastie ];
+    license = lib.licenses.gpl3Plus;
+    platforms = lib.platforms.unix;
+  };
+})
