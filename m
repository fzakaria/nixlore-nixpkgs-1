From: "Sebastian Sellmeier" <mail@sebastian-sellmeier.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] proton-vpn-local-agent: init at 0-unstable-2024-10-10
Date: Wed, 16 Oct 2024 14:12:29 +0000
Message-ID: <349048.patch.71966a76641a@nixpkgs.nixlore.dev>
In-Reply-To: <349048@nixpkgs.nixlore.dev>
References: <349048@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/349048/commits/71966a76641a7fd058cf0c44d2acafca48308af6
X-GitHub-Login: Steinhagen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Newly created library for the ProtonVPN application.
---
 .../pr/proton-vpn-local-agent/package.nix     | 36 +++++++++++++++++++
 1 file changed, 36 insertions(+)
 create mode 100644 pkgs/by-name/pr/proton-vpn-local-agent/package.nix

diff --git a/pkgs/by-name/pr/proton-vpn-local-agent/package.nix b/pkgs/by-name/pr/proton-vpn-local-agent/package.nix
new file mode 100644
index 000000000000..e3b310d744b0
--- /dev/null
+++ b/pkgs/by-name/pr/proton-vpn-local-agent/package.nix
@@ -0,0 +1,36 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  rustPlatform,
+  python3,
+}:
+
+rustPlatform.buildRustPackage rec {
+  pname = "proton-vpn-local-agent";
+  version = "0-unstable-2024-10-10";
+  cargoHash = "sha256-yAeqx9zo4xz4g/klo10vMEcecc8npIUY8tkV/nq11WA=";
+
+  src = fetchFromGitHub {
+    owner = "ProtonVPN";
+    repo = "python-proton-vpn-local-agent";
+    rev = "01332194d217d91a514ecaebcdfbfa3d21ccd1ed";
+    hash = "sha256-I+tbVQzD4xJUsoRF8TU/2EMldVqtfxY3E7PQN3ks0mA=";
+  };
+
+  sourceRoot = "${src.name}/python-proton-vpn-local-agent";
+
+  installPhase = ''
+    # manually install the python binding
+    mkdir -p $out/${python3.sitePackages}/proton/vpn/
+    cp ./target/${stdenv.hostPlatform.rust.cargoShortTarget}/release/libpython_proton_vpn_local_agent.so $out/${python3.sitePackages}/proton/vpn/local_agent.so
+  '';
+
+  meta = {
+    description = "Proton VPN local agent written in Rust with Python bindings";
+    homepage = "https://github.com/ProtonVPN/python-proton-vpn-local-agent";
+    license = lib.licenses.gpl3Only;
+    platforms = lib.platforms.linux;
+    maintainers = with lib.maintainers; [ sebtm ];
+  };
+}
