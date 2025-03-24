From: "d-brasher" <175485311+d-brasher@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mpv-handler: init at 0.3.14
Date: Mon, 24 Mar 2025 22:01:34 +0000
Message-ID: <392888.patch.2299924ea873@nixpkgs.nixlore.dev>
In-Reply-To: <392888@nixpkgs.nixlore.dev>
References: <392888@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/392888/commits/2299924ea8738ad8ade1d49f3916f8bea04cf87c
X-GitHub-Login: d-brasher
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/mp/mpv-handler/package.nix | 43 +++++++++++++++++++++++++
 1 file changed, 43 insertions(+)
 create mode 100644 pkgs/by-name/mp/mpv-handler/package.nix

diff --git a/pkgs/by-name/mp/mpv-handler/package.nix b/pkgs/by-name/mp/mpv-handler/package.nix
new file mode 100644
index 000000000000..931c9a43e08d
--- /dev/null
+++ b/pkgs/by-name/mp/mpv-handler/package.nix
@@ -0,0 +1,43 @@
+{
+  lib,
+  rustPlatform,
+  fetchFromGitHub,
+
+  mpv,
+
+  nix-update-script,
+}:
+
+rustPlatform.buildRustPackage (finalAttrs: {
+  pname = "mpv-handler";
+  version = "0.3.14";
+
+  src = fetchFromGitHub {
+    owner = "akiirui";
+    repo = "mpv-handler";
+    tag = "v${finalAttrs.version}";
+    sha256 = "sha256-QqglGTXUBdClphZYBmxjbw5qJXDPQasR99H3n+5BIRw=";
+  };
+
+  useFetchCargoVendor = true;
+  cargoHash = "sha256-GiGQkEMPzoepjBbGXo2aFjV/pyn+BvToLDNSlASNcnM=";
+
+  buildInputs = [ mpv ];
+
+  postInstall = ''
+    mkdir -p $out/share/applications
+    install -Dm644 share/linux/mpv-handler.desktop $out/share/applications/
+    install -Dm644 share/linux/mpv-handler-debug.desktop $out/share/applications/
+  '';
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Protocol handler for mpv";
+    homepage = "https://github.com/akiirui/mpv-handler";
+    license = lib.licenses.mit;
+    platforms = lib.platforms.linux;
+    maintainers = with lib.maintainers; [ d-brasher ];
+    mainProgram = "mpv-handler";
+  };
+})
