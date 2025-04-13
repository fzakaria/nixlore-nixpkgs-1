From: "Bruno BELANYI" <bruno@belanyi.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] seasonpackarr: init at 0.12.0
Date: Sun, 13 Apr 2025 15:47:02 +0000
Message-ID: <398394.patch.91e1a5304f64@nixpkgs.nixlore.dev>
In-Reply-To: <398394@nixpkgs.nixlore.dev>
References: <398394@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/398394/commits/91e1a5304f64736f158aeac75f3f0157d90bcb3f
X-GitHub-Login: ambroisie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/se/seasonpackarr/package.nix | 45 +++++++++++++++++++++++
 1 file changed, 45 insertions(+)
 create mode 100644 pkgs/by-name/se/seasonpackarr/package.nix

diff --git a/pkgs/by-name/se/seasonpackarr/package.nix b/pkgs/by-name/se/seasonpackarr/package.nix
new file mode 100644
index 000000000000..f86621ac8751
--- /dev/null
+++ b/pkgs/by-name/se/seasonpackarr/package.nix
@@ -0,0 +1,45 @@
+{
+  lib,
+  buildGoModule,
+  fetchFromGitHub,
+  nix-update-script,
+}:
+
+buildGoModule (finalAttrs: {
+  pname = "seasonpackarr";
+  version = "0.12.0";
+
+  src = fetchFromGitHub {
+    owner = "nuxencs";
+    repo = "seasonpackarr";
+    rev = "v${finalAttrs.version}";
+    sha256 = "sha256-l9cnjXCONz3w85ffXJSuraqGmKoC2kEGS1utz5MoZvc=";
+  };
+
+  vendorHash = "sha256-zwGBsORzO8SvxoHU3Cry99vUraM9ZERyRhtjPwGq4GY=";
+
+  ldflags = [
+    "-s"
+    "-w"
+    "-X github.com/nuxencs/seasonpackarr/internal/buildinfo.Version=v${finalAttrs.version}"
+    "-X github.com/nuxencs/seasonpackarr/internal/buildinfo.Commit=v${finalAttrs.version}"
+    "-X github.com/nuxencs/seasonpackarr/internal/buildinfo.Date=unknown"
+  ];
+
+  checkFlags = [
+    # Tries to make API calls
+    "-skip=^Test_TVMaze"
+  ];
+
+  passthru = {
+    updateScript = nix-update-script;
+  };
+
+  meta = with lib; {
+    description = "Automagically hardlink downloaded episodes into a season folder";
+    homepage = "https://github.com/nuxencs/seasonpackarr";
+    maintainers = with maintainers; [ ambroisie ];
+    license = licenses.gpl2Plus;
+    mainProgram = "seasonpackarr";
+  };
+})
