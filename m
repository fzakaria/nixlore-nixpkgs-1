From: "Davide Brognoli" <brognoli.davide.97@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] drafting: init at 1.1
Date: Fri, 26 Apr 2024 15:26:52 +0000
Message-ID: <307005.patch.75d76213ad28@nixpkgs.nixlore.dev>
In-Reply-To: <307005@nixpkgs.nixlore.dev>
References: <307005@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/307005/commits/75d76213ad28daefe18b5ca49c51613fccfcd2eb
X-GitHub-Login: Locorock
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/dr/drafting/default.nix | 28 ++++++++++++++++++++++++++++
 pkgs/top-level/all-packages.nix      |  2 ++
 2 files changed, 30 insertions(+)
 create mode 100644 pkgs/by-name/dr/drafting/default.nix

diff --git a/pkgs/by-name/dr/drafting/default.nix b/pkgs/by-name/dr/drafting/default.nix
new file mode 100644
index 000000000000..89bd699e395e
--- /dev/null
+++ b/pkgs/by-name/dr/drafting/default.nix
@@ -0,0 +1,28 @@
+{ lib, stdenvNoCC, fetchFromGitHub }:
+
+stdenvNoCC.mkDerivation rec {
+  pname = "drafting";
+  version = "1.1";
+
+  src = fetchFromGitHub {
+    owner = "indestructible-type";
+    repo = "Drafting";
+    rev = "14182b3381808ecb310dbe83673ae86a7e4e0e2d";
+    hash = "sha256-Ejo4getOk8gx6fxhZlvh4AAJrJtWJH0UyEpG+a+26wI=";
+  };
+
+  installPhase = ''
+    runHook preInstall
+
+    install -Dm644 fonts/otf/*.otf -t $out/share/fonts/opentype
+
+    runHook postInstall
+  '';
+
+  meta = with lib; {
+    homepage = "https://github.com/indestructible-type/Drafting";
+    description = "A monospace font by Indestructible Type";
+    license = licenses.ofl;
+    maintainers = [ maintainers.locorock ];
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index d86301632c8b..4e0cb8182d0e 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -257,6 +257,8 @@ with pkgs;
 
   dra-cla = callPackage ../applications/video/dra-cla { };
 
+  drafting = callPackage ../by-name/dr/drafting { };
+
   anime-downloader = callPackage ../applications/video/anime-downloader { };
 
   aocd = with python3Packages; toPythonApplication aocd;
