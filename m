From: "kinzoku-dev" <kinzokudev4869@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] mapscii: init at 0.3.1
Date: Sat, 11 Nov 2023 23:02:57 +0000
Message-ID: <266925.patch.fda7293d15fe@nixpkgs.nixlore.dev>
In-Reply-To: <266925@nixpkgs.nixlore.dev>
References: <266925@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/266925/commits/fda7293d15feed9a10c21de020677a8eedfc08ec
X-GitHub-Login: kinzokudev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: IogaMaster <67164465+IogaMaster@users.noreply.github.com>
---
 pkgs/by-name/ma/mapscii/package.nix | 28 ++++++++++++++++++++++++++++
 1 file changed, 28 insertions(+)
 create mode 100644 pkgs/by-name/ma/mapscii/package.nix

diff --git a/pkgs/by-name/ma/mapscii/package.nix b/pkgs/by-name/ma/mapscii/package.nix
new file mode 100644
index 000000000000..088e5bd4b567
--- /dev/null
+++ b/pkgs/by-name/ma/mapscii/package.nix
@@ -0,0 +1,28 @@
+{ lib
+, fetchFromGitHub
+, buildNpmPackage
+}:
+buildNpmPackage rec {
+  pname = "mapscii";
+  version = "0.3.1";
+
+  src = fetchFromGitHub {
+    owner = "rastapasta";
+    repo = "mapscii";
+    rev = "v${version}";
+    hash = "sha256-IFVX3l2b3pu0nfMZebVix0mwHUvnE2NUNrB3+jr3G2Q=";
+  };
+
+  npmDepsHash = "sha256-w/gTRritttShxrj6n6RzjCVin6TjJl+o/sVoBafAM+0=";
+
+  dontNpmBuild = true;
+
+  meta = with lib; {
+    description = "MapSCII is a Braille & ASCII world map renderer for your console";
+    homepage = "https://github.com/rastapasta/mapscii";
+    license = licenses.mit;
+    maintainers = with maintainers; [ kinzoku ];
+    mainProgram = "mapscii";
+    platforms = platforms.all;
+  };
+}
