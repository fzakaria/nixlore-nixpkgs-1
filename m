From: "Anomalocaridid" <29845794+Anomalocaridid@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] windowtolayer: init at 0-unstable-2025-01-26
Date: Thu, 13 Feb 2025 00:04:59 +0000
Message-ID: <381601.patch.d2c46961d654@nixpkgs.nixlore.dev>
In-Reply-To: <381601@nixpkgs.nixlore.dev>
References: <381601@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/381601/commits/d2c46961d654b849a5bd7737a8d080862051b2a1
X-GitHub-Login: Anomalocaridid
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/wi/windowtolayer/package.nix | 40 +++++++++++++++++++++++
 1 file changed, 40 insertions(+)
 create mode 100644 pkgs/by-name/wi/windowtolayer/package.nix

diff --git a/pkgs/by-name/wi/windowtolayer/package.nix b/pkgs/by-name/wi/windowtolayer/package.nix
new file mode 100644
index 000000000000..347dcbf23f77
--- /dev/null
+++ b/pkgs/by-name/wi/windowtolayer/package.nix
@@ -0,0 +1,40 @@
+{
+  lib,
+  rustPlatform,
+  fetchFromGitLab,
+  python3,
+  unstableGitUpdater,
+  rustfmt,
+}:
+rustPlatform.buildRustPackage {
+  pname = "windowtolayer";
+  version = "0-unstable-2025-01-26";
+
+  src = fetchFromGitLab {
+    domain = "gitlab.freedesktop.org";
+    owner = "mstoeckl";
+    repo = "windowtolayer";
+    rev = "5ddb3a2834c834af4ec412bb2ba2c77431953d51";
+    hash = "sha256-PzKx8lkWDJGVj1Azc/vfbSPYV7x5+ZnCGMAAK4o207Y=";
+  };
+
+  cargoHash = "sha256-XuSlbBLWUkPsA0DYC4qemvAGyynkkuznA5FGBKRmNso=";
+  useFetchCargoVendor = true;
+
+  nativeBuildInputs = [
+    python3
+    rustfmt
+  ];
+
+  passthru.updateScript = unstableGitUpdater {
+    url = "https://gitlab.freedesktop.org/mstoeckl/windowtolayer.git";
+  };
+
+  meta = {
+    description = "Display existing Wayland applications as a wallpaper instead";
+    homepage = "https://gitlab.freedesktop.org/mstoeckl/windowtolayer";
+    mainProgram = "windowtolayer";
+    license = lib.licenses.gpl3Plus;
+    maintainers = with lib.maintainers; [ anomalocaris ];
+  };
+}
