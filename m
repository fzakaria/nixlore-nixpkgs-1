From: "Sefa Eyeoglu" <contact@scrumplex.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] xrizer: init at 0.1
Date: Mon, 06 Jan 2025 08:11:33 +0000
Message-ID: <371366.patch.cab779fbcc35@nixpkgs.nixlore.dev>
In-Reply-To: <371366@nixpkgs.nixlore.dev>
References: <371366@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/371366/commits/cab779fbcc35d1b28b262cf88326a57e0a79fcc4
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Sefa Eyeoglu <contact@scrumplex.net>
(cherry picked from commit f744c156d887c99c6642a3887d40e7309137a06e)
---
 pkgs/by-name/xr/xrizer/package.nix | 60 ++++++++++++++++++++++++++++++
 1 file changed, 60 insertions(+)
 create mode 100644 pkgs/by-name/xr/xrizer/package.nix

diff --git a/pkgs/by-name/xr/xrizer/package.nix b/pkgs/by-name/xr/xrizer/package.nix
new file mode 100644
index 000000000000..b37e42f483fc
--- /dev/null
+++ b/pkgs/by-name/xr/xrizer/package.nix
@@ -0,0 +1,60 @@
+{
+  fetchFromGitHub,
+  lib,
+  libxkbcommon,
+  nix-update-script,
+  openxr-loader,
+  pkg-config,
+  rustPlatform,
+  shaderc,
+  vulkan-loader,
+}:
+rustPlatform.buildRustPackage rec {
+  pname = "xrizer";
+  version = "0.1";
+
+  src = fetchFromGitHub {
+    owner = "Supreeeme";
+    repo = "xrizer";
+    tag = "v${version}";
+    hash = "sha256-0szkc/EURm4N0gl+tSFhLeQTYPX7ZgBHXwpP11Ju8Ng=";
+  };
+
+  useFetchCargoVendor = true;
+  cargoHash = "sha256-xyiEKPnko9mpEsUfl7wuAAsobRTwBHhZuKuU/HP4Ujs=";
+
+  nativeBuildInputs = [
+    pkg-config
+    rustPlatform.bindgenHook
+    shaderc
+  ];
+
+  buildInputs = [
+    libxkbcommon
+    vulkan-loader
+    openxr-loader
+  ];
+
+  postPatch = ''
+    substituteInPlace Cargo.toml \
+      --replace-fail 'features = ["static"]' 'features = ["linked"]'
+  '';
+
+  postInstall = ''
+    mkdir -p $out/lib/xrizer/bin/linux64
+    ln -s "$out/lib/libxrizer.so" "$out/lib/xrizer/bin/linux64/vrclient.so"
+  '';
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "XR-ize your favorite OpenVR games";
+    homepage = "https://github.com/Supreeeme/xrizer";
+    license = lib.licenses.gpl3Only;
+    maintainers = with lib.maintainers; [ Scrumplex ];
+    # TODO: support more systems
+    # To do so, we need to map systems to the format openvr expects.
+    # i.e. x86_64-linux -> linux64, aarch64-linux -> linuxarm64
+    platforms = [ "x86_64-linux" ];
+  };
+}
