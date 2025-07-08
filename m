From: "ozwaldorf" <self@ossian.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] lutgen-studio: init at 0.1.1
Date: Tue, 08 Jul 2025 15:02:32 +0000
Message-ID: <423502.patch.10dd5549d802@nixpkgs.nixlore.dev>
In-Reply-To: <423502@nixpkgs.nixlore.dev>
References: <423502@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/423502/commits/10dd5549d8022c4de0fd3e0519257a09bb5b988f
X-GitHub-Login: ozwaldorf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/lu/lutgen-studio/package.nix | 73 +++++++++++++++++++++++
 1 file changed, 73 insertions(+)
 create mode 100644 pkgs/by-name/lu/lutgen-studio/package.nix

diff --git a/pkgs/by-name/lu/lutgen-studio/package.nix b/pkgs/by-name/lu/lutgen-studio/package.nix
new file mode 100644
index 000000000000..28de6dea56b1
--- /dev/null
+++ b/pkgs/by-name/lu/lutgen-studio/package.nix
@@ -0,0 +1,73 @@
+{
+  lib,
+  fetchFromGitHub,
+  rustPlatform,
+  makeWrapper,
+
+  fontconfig,
+  libGL,
+  libxkbcommon,
+  openssl,
+  wayland,
+  xorg,
+  zenity,
+
+  nix-update-script,
+}:
+
+rustPlatform.buildRustPackage rec {
+  pname = "lutgen-studio";
+  version = "0.1.1";
+
+  src = fetchFromGitHub {
+    owner = "ozwaldorf";
+    repo = "lutgen-rs";
+    tag = "${pname}-v${version}";
+    hash = "sha256-Gv64Z4OiC/GrDOuKWiPwDEqjCpwzD4k+f46EQwKWbI0=";
+  };
+
+  useFetchCargoVendor = true;
+  cargoHash = "sha256-8A8eviGtwVd9Ve04vKa5JH6x7M1qS7slS9QwP+hisVc=";
+
+  cargoBuildFlags = [
+    "--bin"
+    "${pname}"
+  ];
+  cargoTestFlags = [
+    "-p"
+    "${pname}"
+  ];
+
+  nativeBuildInputs = [ makeWrapper ];
+
+  # Include dynamically loaded libraries
+  LD_LIBRARY_PATH = "${lib.makeLibraryPath ([
+    fontconfig
+    libGL
+    libxkbcommon
+    openssl
+    wayland
+    xorg.libXcursor
+    xorg.libXrandr
+    xorg.libXi
+    xorg.libX11
+  ])}";
+
+  postInstall = ''
+    wrapProgram "$out/bin/${pname}" \
+      --set LD_LIBRARY_PATH "${LD_LIBRARY_PATH}" \
+      --set PATH "${zenity}/bin"
+  '';
+
+  passthru.updateScript = nix-update-script {
+    extraArgs = [ "--version-regex=^${pname}-v([0-9.]+)$" ];
+  };
+
+  meta = with lib; {
+    description = "Offical GUI for Lutgen, the best way to apply popular colorschemes to any image or wallpaper";
+    homepage = "https://github.com/ozwaldorf/lutgen-rs";
+    maintainers = with maintainers; [ ozwaldorf ];
+    mainProgram = "${pname}";
+    license = licenses.mit;
+  };
+}
