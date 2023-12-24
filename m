From: "Patrick Widmer" <patrick.widmer@ergon.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] himitsu-ssh: init at unstable-2023-12-05
Date: Sun, 24 Dec 2023 11:02:42 +0000
Message-ID: <276449.patch.3b06ab8b2892@nixpkgs.nixlore.dev>
In-Reply-To: <276449@nixpkgs.nixlore.dev>
References: <276449@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/276449/commits/3b06ab8b2892034e706f1913097adf99adaeb03a
X-GitHub-Login: patwid
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/security/himitsu-ssh/default.nix | 45 +++++++++++++++++++++
 pkgs/top-level/all-packages.nix             |  2 +
 2 files changed, 47 insertions(+)
 create mode 100644 pkgs/tools/security/himitsu-ssh/default.nix

diff --git a/pkgs/tools/security/himitsu-ssh/default.nix b/pkgs/tools/security/himitsu-ssh/default.nix
new file mode 100644
index 000000000000..24e5ccecd4ef
--- /dev/null
+++ b/pkgs/tools/security/himitsu-ssh/default.nix
@@ -0,0 +1,45 @@
+{ lib
+, stdenv
+, fetchFromSourcehut
+, hare
+, hareThirdParty
+, himitsu
+, scdoc
+}:
+
+stdenv.mkDerivation rec {
+  pname = "himitsu-ssh";
+  version = "unstable-2023-12-05";
+
+  src = fetchFromSourcehut {
+    name = pname + "-src";
+    owner = "~sircmpwn";
+    repo = pname;
+    rev = "09b33fef81617fae200d8853cc18adb9ebc62119";
+    hash = "sha256-2bv3MPl4m7oVDdrL0ZuFq5mmPRGWlb0uzby1sE/XDEA=";
+  };
+
+  nativeBuildInputs = [
+    hare
+    hareThirdParty.hare-ssh
+    scdoc
+  ];
+
+  buildInputs = [
+    himitsu
+  ];
+
+  preConfigure = ''
+    export HARECACHE=$(mktemp -d)
+  '';
+
+  installFlags = [ "PREFIX=" "DESTDIR=$(out)" ];
+
+  meta = with lib; {
+    homepage = "https://git.sr.ht/~sircmpwn/himitsu-ssh";
+    description = "Himitsu integration for SSH";
+    license = licenses.gpl3Only;
+    maintainers = with maintainers; [ patwid ];
+    inherit (hare.meta) platforms badPlatforms;
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 6821b292cde7..eced8f24676f 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -3975,6 +3975,8 @@ with pkgs;
 
   himitsu-firefox = callPackage ../tools/security/himitsu-firefox { };
 
+  himitsu-ssh = callPackage ../tools/security/himitsu-ssh { };
+
   hinit = haskell.lib.compose.justStaticExecutables haskellPackages.hinit;
 
   hostctl = callPackage ../tools/system/hostctl { };
