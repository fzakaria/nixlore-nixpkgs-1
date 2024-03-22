From: "Felix Leitz" <felix.leitz92@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/7] deej: init at 0.9.10
Date: Fri, 22 Mar 2024 22:15:37 +0000
Message-ID: <298188.patch.85c9c37865a2@nixpkgs.nixlore.dev>
In-Reply-To: <298188@nixpkgs.nixlore.dev>
References: <298188@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/298188/commits/85c9c37865a2ba915a7eb16680a7675ddbe5e3ea
X-GitHub-Login: lzszt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/de/deej/package.nix | 48 ++++++++++++++++++++++++++++++++
 1 file changed, 48 insertions(+)
 create mode 100644 pkgs/by-name/de/deej/package.nix

diff --git a/pkgs/by-name/de/deej/package.nix b/pkgs/by-name/de/deej/package.nix
new file mode 100644
index 000000000000..ff9c259d7e69
--- /dev/null
+++ b/pkgs/by-name/de/deej/package.nix
@@ -0,0 +1,48 @@
+{ lib,
+  buildGoModule,
+  fetchFromGitHub,
+  pkg-config,
+  libappindicator-gtk3,
+  webkitgtk
+}:
+
+buildGoModule rec {
+  pname = "deej";
+  version = "0.9.10";
+  rev = "7567f83f2773e40cb950101d0784c96b1e566509";
+
+  src = fetchFromGitHub {
+    owner = "omriharel";
+    repo = "deej";
+    rev = rev;
+    hash = "sha256-T6S3FQ9vxl4R3D+uiJ83z1ueK+3pfASEjpRI+HjIV0M=";
+  };
+
+  vendorHash = "sha256-1gjFPD7YV2MTp+kyC+hsj+NThmYG3hlt6AlOzXmEKyA=";
+
+  ldflags = [
+    "-X main.versionTag=v${version}"
+    "-X main.gitCommit=${rev}"
+    "-X main.buildType=nix-release"
+    "-s"
+    "-w"
+  ];
+
+  nativeBuildInputs = [ pkg-config ];
+  buildInputs = [ libappindicator-gtk3 webkitgtk ];
+
+  meta = with lib; {
+    description = ''
+      deej is an open-source hardware volume mixer for Windows and Linux PCs.
+      It lets you use real-life sliders (like a DJ!) to seamlessly control the volumes
+      of different apps (such as your music player, the game you're playing and your voice
+      chat session) without having to stop what you're doing.
+    '';
+
+    homepage = "https://github.com/omriharel/deej";
+    maintainers = with maintainers; [ lzszt ];
+    license = licenses.mit;
+
+    mainProgram = "cmd";
+  };
+}
