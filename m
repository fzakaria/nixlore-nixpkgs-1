From: "squalus" <squalus@squalus.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] scarlett2: init at 0-unstable-2024-04-06
Date: Wed, 24 Jul 2024 06:42:45 +0000
Message-ID: <329588.patch.97f956f7ef1d@nixpkgs.nixlore.dev>
In-Reply-To: <329588@nixpkgs.nixlore.dev>
References: <329588@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/329588/commits/97f956f7ef1d597f1608e3db56bfe6098d5df394
X-GitHub-Login: squalus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sc/scarlett2/package.nix | 63 +++++++++++++++++++++++++++
 1 file changed, 63 insertions(+)
 create mode 100644 pkgs/by-name/sc/scarlett2/package.nix

diff --git a/pkgs/by-name/sc/scarlett2/package.nix b/pkgs/by-name/sc/scarlett2/package.nix
new file mode 100644
index 000000000000..82d7be656f52
--- /dev/null
+++ b/pkgs/by-name/sc/scarlett2/package.nix
@@ -0,0 +1,63 @@
+{
+  stdenv,
+  fetchFromGitHub,
+  alsa-lib,
+  openssl,
+  pkg-config,
+  lib,
+  unstableGitUpdater,
+}:
+
+let
+
+  firmwareSrc = fetchFromGitHub {
+    owner = "geoffreybennett";
+    repo = "scarlett2-firmware";
+    rev = "f628dfb4d2e874b2078dbb43e8c1d59dd6553dd1";
+    hash = "sha256-s61eyS47SuIbK9KR59XxHpybvl9tHFWPLkpHmdqwO24=";
+  };
+
+in
+stdenv.mkDerivation {
+
+  pname = "scarlett2";
+
+  version = "0-unstable-2024-04-06";
+
+  src = fetchFromGitHub {
+    owner = "geoffreybennett";
+    repo = "scarlett2";
+    rev = "1c262bcac11bceb6da8334b8f5b56d3c9331bfc8";
+    hash = "sha256-yhmXVfys300NwZ8UJ7WvOyNkGP3OkIVoRaToF+SenQA=";
+  };
+
+  buildInputs = [
+    alsa-lib
+    openssl
+  ];
+
+  nativeBuildInputs = [ pkg-config ];
+
+  preBuild = ''
+    makeFlagsArray+=( PREFIX=$out )
+  '';
+
+  passthru.updateScript = unstableGitUpdater { };
+
+  # the program expects to find firmware files in a directory called "firmware" relative to the resolved path of the binary
+  postInstall = ''
+    mkdir -p $out/share
+    mv $out/bin/scarlett2 $out/share
+    ln -s $out/share/scarlett2 $out/bin/scarlett2
+    ln -s ${firmwareSrc}/firmware $out/share/firmware
+  '';
+
+  meta = {
+    description = "Scarlett2 Firmware Management Utility for Scarlett 2nd, 3rd, and 4th Gen, Clarett USB, and Clarett+ interfaces";
+    homepage = "https://github.com/geoffreybennett/scarlett2";
+    license = lib.licenses.gpl3Only;
+    maintainers = with lib.maintainers; [ squalus ];
+    mainProgram = "scarlett2";
+  };
+
+}
