From: "Phil Kulak" <phil@kulak.us>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Add the filtile layout manager.
Date: Sat, 24 Feb 2024 22:22:54 +0000
Message-ID: <291251.patch.f0c5964c6f39@nixpkgs.nixlore.dev>
In-Reply-To: <291251@nixpkgs.nixlore.dev>
References: <291251@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/291251/commits/f0c5964c6f395be3691cb272920f7b2a217ead17
X-GitHub-Login: pkulak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../misc/river-filtile/default.nix            | 32 +++++++++++++++++++
 1 file changed, 32 insertions(+)
 create mode 100644 pkgs/applications/misc/river-filtile/default.nix

diff --git a/pkgs/applications/misc/river-filtile/default.nix b/pkgs/applications/misc/river-filtile/default.nix
new file mode 100644
index 000000000000..ae64adddf6e9
--- /dev/null
+++ b/pkgs/applications/misc/river-filtile/default.nix
@@ -0,0 +1,32 @@
+{ lib
+, rustPlatform
+, fetchFromGitHub
+, pkg-config
+}:
+
+rustPlatform.buildRustPackage rec {
+  pname = "river-filtile";
+  version = "1.1.0";
+
+  src = fetchFromGitHub {
+    owner = "pkulak";
+    repo = "filtile";
+    rev = "v${version}";
+    hash = "sha256-51lrmti5/fTJpl0eF4BRvosT76wWfWdYI1yJJahi0Aw=";
+  };
+
+  cargoHash = "sha256-KWapy2p9kVzgx5oqCo0+7DNaVlDaHYHNi8Mra2I13DQ=";
+
+  nativeBuildInputs = [
+    pkg-config
+  ];
+
+  meta = with lib; {
+    description = "A layout manager for the River window manager.";
+    homepage = "https://github.com/pkulak/filtile";
+    license = licenses.gpl3Only;
+    platforms = platforms.linux;
+    maintainers = with maintainers; [ pkulak ];
+    mainProgram = "filtile";
+  };
+}
