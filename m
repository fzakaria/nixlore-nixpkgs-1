From: "oluceps" <i@oluceps.uk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] geo: init at 1.1
Date: Mon, 01 Jul 2024 07:39:39 +0000
Message-ID: <323744.patch.b9d66aa85282@nixpkgs.nixlore.dev>
In-Reply-To: <323744@nixpkgs.nixlore.dev>
References: <323744@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/323744/commits/b9d66aa852822cf0cee2bdbfa74fe47a8f099b6c
X-GitHub-Login: oluceps
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Anderson Torres <torres.anderson.85@protonmail.com>
Co-authored-by: Aleksana <alexander.huang.y@gmail.com>
Co-authored-by: h7x4 <h7x4@nani.wtf>
Co-authored-by: seth <getchoo@tuta.io>
---
 pkgs/by-name/ge/geo/package.nix | 50 +++++++++++++++++++++++++++++++++
 1 file changed, 50 insertions(+)
 create mode 100644 pkgs/by-name/ge/geo/package.nix

diff --git a/pkgs/by-name/ge/geo/package.nix b/pkgs/by-name/ge/geo/package.nix
new file mode 100644
index 000000000000..2edea658c43d
--- /dev/null
+++ b/pkgs/by-name/ge/geo/package.nix
@@ -0,0 +1,50 @@
+{
+  lib,
+  buildGoModule,
+  fetchFromGitHub,
+  nix-update-script,
+  testers,
+  geo,
+}:
+
+buildGoModule rec {
+  pname = "geo";
+  version = "1.1";
+
+  src = fetchFromGitHub {
+    owner = "MetaCubeX";
+    repo = "geo";
+    rev = "v${version}";
+    hash = "sha256-lwFBevf3iP90LgnfUqweCjPBJPr2vMFtRqQXXUC+cRA=";
+  };
+
+  postPatch = ''
+    substituteInPlace constant.go \
+      --replace-fail 'Version = "0.1"' 'Version = "${version}"'
+  '';
+
+  vendorHash = "sha256-FXvuojlMZRzi8TIQ2aPiDH7F9c+2dpe4PYzYWljfUIc=";
+
+  ldflags = [
+    "-s"
+    "-w"
+  ];
+
+  passthru = {
+    updateScript = nix-update-script { };
+    tests.version = testers.testVersion {
+      package = geo;
+      command = "${lib.getExe geo} --help";
+      version = "v${version}";
+    };
+  };
+
+  meta = {
+    description = "Easy way to manage all your Geo resources";
+    homepage = "https://github.com/MetaCubeX/geo";
+    changelog = "https://github.com/MetaCubeX/geo/releases/tag/v${version}";
+    license = lib.licenses.gpl3Plus;
+    maintainers = with lib.maintainers; [ oluceps ];
+    mainProgram = "geo";
+  };
+}
