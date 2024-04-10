From: "krovuxdev" <62192487+krovuxdev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] sss: init at 0.1.5
Date: Wed, 10 Apr 2024 18:43:22 +0000
Message-ID: <303178.patch.1b8cc6f817e7@nixpkgs.nixlore.dev>
In-Reply-To: <303178@nixpkgs.nixlore.dev>
References: <303178@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/303178/commits/1b8cc6f817e75e61fe8a78c8a7387915f46aeaa0
X-GitHub-Login: krovuxdev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

sss: init at 0.1.5
---
 pkgs/by-name/ss/sss/package.nix | 51 +++++++++++++++++++++++++++++++++
 1 file changed, 51 insertions(+)
 create mode 100644 pkgs/by-name/ss/sss/package.nix

diff --git a/pkgs/by-name/ss/sss/package.nix b/pkgs/by-name/ss/sss/package.nix
new file mode 100644
index 000000000000..6d413ff5d559
--- /dev/null
+++ b/pkgs/by-name/ss/sss/package.nix
@@ -0,0 +1,51 @@
+{
+  rustPlatform,
+  fetchFromGitHub,
+  pkg-config,
+  fontconfig,
+  freetype,
+  libxcb,
+  lib,
+}:
+
+rustPlatform.buildRustPackage rec {
+  pname = "sss";
+  version = "0.1.5";
+
+  src = fetchFromGitHub {
+    owner = "SergioRibera";
+    repo = "sss";
+    rev = "sss_cli/v${version}";
+    hash = "sha256-ZcCfPnWE1hEPeVdlh4l4XsV4VAl10+xSsm5/9NPjXpc=";
+  };
+
+  useFetchCargoVendor = true;
+
+  cargoHash = "sha256-twnJesIgjMMo/zuI0p+SwhSjBwUWSeADxyewKglFej0=";
+
+  cargoBuildFlags = [
+    "-p"
+    "sss_cli"
+  ];
+
+  nativeBuildInputs = [ pkg-config ];
+
+  buildInputs = [
+    fontconfig
+    freetype
+    libxcb
+  ];
+
+  doCheck = false;
+
+  meta = with lib; {
+    description = "CLI and library to take amazing screenshot of screen";
+    mainProgram = "sss";
+    homepage = "https://github.com/SergioRibera/sss";
+    license = with licenses; [
+      asl20
+      mit
+    ];
+    maintainers = with maintainers; [ krovuxdev ];
+  };
+}
