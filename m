From: "Pandapip1" <Pandapip1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/9] pappl2: init at 0-unstable-2024-05-22
Date: Wed, 22 May 2024 17:58:33 +0000
Message-ID: <313745.patch.80a2b84def48@nixpkgs.nixlore.dev>
In-Reply-To: <313745@nixpkgs.nixlore.dev>
References: <313745@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/313745/commits/80a2b84def48f23d254f43249b0fd0d344dfb6d4
X-GitHub-Login: Pandapip1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pa/pappl2/package.nix | 64 ++++++++++++++++++++++++++++++
 1 file changed, 64 insertions(+)
 create mode 100644 pkgs/by-name/pa/pappl2/package.nix

diff --git a/pkgs/by-name/pa/pappl2/package.nix b/pkgs/by-name/pa/pappl2/package.nix
new file mode 100644
index 000000000000..a9a96a2d6d15
--- /dev/null
+++ b/pkgs/by-name/pa/pappl2/package.nix
@@ -0,0 +1,64 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  libcups3,
+  libjpeg,
+  libpng,
+  libusb1,
+  pam,
+  pkg-config,
+  nix-update-script,
+  enableJpeg ? true,
+  enablePng ? true,
+  enableUsb ? true,
+  enablePam ? true,
+}:
+
+stdenv.mkDerivation {
+  pname = "pappl2";
+  version = "0-unstable-2024-05-22";
+
+  src = fetchFromGitHub {
+    owner = "michaelrsweet";
+    repo = "pappl";
+    rev = "0803683ad4255a58b35762c36d5abcd771e0fd45";
+    sha256 = "sha256-tptZ0JSk25F+pmlrO2yH6q8WB8T73NiYsjiA06i4Qdw=";
+  };
+
+  strictDeps = true;
+  nativeBuildInputs = [ pkg-config ];
+  buildInputs =
+    [ libcups3 ]
+    ++ lib.optional enableJpeg libjpeg
+    ++ lib.optional enablePng libpng
+    ++ lib.optional enableUsb libusb1
+    ++ lib.optional enablePam pam;
+
+  configureFlags =
+    [
+      "--localstatedir=/var"
+      "--sysconfdir=/etc"
+    ]
+    ++ lib.optional enableJpeg "--enable-libjpeg"
+    ++ lib.optional enablePng "--enable-libpng"
+    ++ lib.optional enableUsb "--enable-libusb"
+    ++ lib.optional (!enablePam) "--disable-libpam";
+
+  doCheck = false; # testing requires some networking
+  doInstallCheck = true;
+  installCheckPhase = ''
+    $out/bin/pappl2-makeresheader --help
+  '';
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "C-based framework/library for developing CUPS Printer Applications";
+    mainProgram = "pappl2-makeresheader";
+    homepage = "https://github.com/michaelrsweet/pappl";
+    license = lib.licenses.asl20;
+    platforms = lib.platforms.all;
+    maintainers = with lib.maintainers; [ pandapip1 ];
+  };
+}
