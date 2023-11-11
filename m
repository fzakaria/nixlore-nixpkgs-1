From: "schnusch" <schnusch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] dmodman: init at 0.2.3
Date: Sat, 11 Nov 2023 17:57:24 +0000
Message-ID: <266887.patch.b2877c68013e@nixpkgs.nixlore.dev>
In-Reply-To: <266887@nixpkgs.nixlore.dev>
References: <266887@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/266887/commits/b2877c68013e23d9d0282dfb01ba2fa8a84ac3db
X-GitHub-Login: schnusch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/dm/dmodman/package.nix | 52 +++++++++++++++++++++++++++++
 1 file changed, 52 insertions(+)
 create mode 100644 pkgs/by-name/dm/dmodman/package.nix

diff --git a/pkgs/by-name/dm/dmodman/package.nix b/pkgs/by-name/dm/dmodman/package.nix
new file mode 100644
index 000000000000..fec3e504ac2f
--- /dev/null
+++ b/pkgs/by-name/dm/dmodman/package.nix
@@ -0,0 +1,52 @@
+{ lib
+, fetchFromGitHub
+, fetchpatch
+, openssl
+, pkg-config
+, rustPlatform
+, nxmUrlHandler ? true
+}:
+
+rustPlatform.buildRustPackage rec {
+  pname = "dmodman";
+  version = "0.2.3";
+
+  src = fetchFromGitHub {
+    owner = "dandels";
+    repo = pname;
+    rev = "v${version}";
+    hash = "sha256-SpfQzL9bFW/hvYSTBy+sI8FsywbohyvT2ZgpMl6KuEg=";
+  };
+
+  patches = [
+    # fix test that broke when a field became optional
+    (fetchpatch {
+      url = "https://github.com/dandels/dmodman/commit/dad568ddc121172c47807dcb39534becaba98684.diff";
+      hash = "sha256-W/XlYYtT0vr1QjSixG75Q+Y+XNjOK6jSqvBMB1qbqvk=";
+    })
+  ];
+
+  cargoHash = "sha256-ecchFPJBVsJZZ5rVYsjiJUrgm3rBdO+iU8JtuQ4PTN0=";
+
+  nativeBuildInputs = [
+    pkg-config
+  ];
+
+  buildInputs = [
+    openssl
+  ];
+
+  postInstall = lib.optionalString nxmUrlHandler ''
+    mkdir -p $out/share/applications
+    substitute dmodman.desktop $out/share/applications/dmodman.desktop \
+      --replace 'Exec=dmodman' "Exec=$out/bin/dmodman"
+  '';
+
+  meta = with lib; {
+    description = "TUI downloader and update checker for Nexusmods.com";
+    homepage = "https://github.com/dandels/dmodman";
+    license = licenses.mit;
+    mainProgram = "dmodman";
+    maintainers = [ maintainers.schnusch ];
+  };
+}
