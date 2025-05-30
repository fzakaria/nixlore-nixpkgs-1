From: "viitorags" <vitorgabriels1000@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 01/10] pokemon-colorscripts: init at 2024-10-19-8fab453
Date: Fri, 30 May 2025 20:51:59 +0000
Message-ID: <412473.patch.3229f9ba4a17@nixpkgs.nixlore.dev>
In-Reply-To: <412473@nixpkgs.nixlore.dev>
References: <412473@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/412473/commits/3229f9ba4a1717d1ac0db180431b48d20f9038ed
X-GitHub-Login: viitorags
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../po/pokemon-colorscripts/package.nix       | 39 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 +
 2 files changed, 41 insertions(+)
 create mode 100644 pkgs/by-name/po/pokemon-colorscripts/package.nix

diff --git a/pkgs/by-name/po/pokemon-colorscripts/package.nix b/pkgs/by-name/po/pokemon-colorscripts/package.nix
new file mode 100644
index 000000000000..5f9dd8c4007d
--- /dev/null
+++ b/pkgs/by-name/po/pokemon-colorscripts/package.nix
@@ -0,0 +1,39 @@
+{
+  stdenv,
+  fetchFromGitLab,
+  # patchShebangs,
+  lib,
+  ...
+}:
+
+stdenv.mkDerivation {
+  pname = "pokemon-colorscripts";
+  version = "2024-10-19-8fab453";
+
+  src = fetchFromGitLab {
+    owner = "phoneybadger";
+    repo = "pokemon-colorscripts";
+    rev = "8fab453f15eeb20cbae61e297698e2a892a690b9";
+    sha256 = "19bybxbdid0xf92sz4w8i0rcjf0xr0v0yjrchnbjvvddfaj6d9c0";
+  };
+
+  # nativeBuildInputs = [ patchShebangs ];
+
+  postPatch = ''
+    patchShebangs ./install.sh
+    substituteInPlace install.sh --replace /usr/local $out
+  '';
+
+  installPhase = ''
+    mkdir -p $out/opt
+    mkdir -p $out/bin
+    ./install.sh
+  '';
+
+  meta = with lib; {
+    description = "Scripts for Pokémon color manipulation";
+    homepage = "https://gitlab.com/phoneybadger/pokemon-colorscripts";
+    license = licenses.mit;
+    maintainers = with maintainers; [ viitorags ];
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index e5d3682cdcca..4eb4de781857 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -2365,6 +2365,8 @@ with pkgs;
     electron = electron_35;
   };
 
+  pokemon-colorscripts = callPackage ../by-name/po/pokemon-colorscripts/package.nix { };
+
   pixcat = with python3Packages; toPythonApplication pixcat;
 
   pyznap = python3Packages.callPackage ../tools/backup/pyznap { };
