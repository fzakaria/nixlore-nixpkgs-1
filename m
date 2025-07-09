From: "ern775" <eren.demir2479090@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/8] omenrgb: init at master
Date: Wed, 09 Jul 2025 10:39:57 +0000
Message-ID: <423745.patch.c0bc5911611c@nixpkgs.nixlore.dev>
In-Reply-To: <423745@nixpkgs.nixlore.dev>
References: <423745@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/423745/commits/c0bc5911611ca5eb2624a77ad15b6d7afebb18cc
X-GitHub-Login: ern775
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/om/omenrgb/package.nix | 57 +++++++++++++++++++++++++++++
 1 file changed, 57 insertions(+)
 create mode 100644 pkgs/by-name/om/omenrgb/package.nix

diff --git a/pkgs/by-name/om/omenrgb/package.nix b/pkgs/by-name/om/omenrgb/package.nix
new file mode 100644
index 000000000000..3e5f70053dc3
--- /dev/null
+++ b/pkgs/by-name/om/omenrgb/package.nix
@@ -0,0 +1,57 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  gcc,
+  wxGTK32,
+  coreutils,
+}:
+
+stdenv.mkDerivation {
+  pname = "omenrgb";
+  version = "master";
+
+  src = fetchFromGitHub {
+    owner = "lemogne";
+    repo = "omenrgb";
+    rev = "5b68bc0a299df8926a03cded868766cc95ba644f";
+    hash = "sha256-lIr0Er4kt4UKeqg8smroBZ7ToOywP8C80+eIgGs3tWg=";
+  };
+
+  postPatch = ''
+    substituteInPlace ./backlight.rules \
+      --replace-fail '/bin/chmod' '${coreutils}/bin/chmod'
+  '';
+
+  buildInputs = [
+    gcc
+    wxGTK32
+  ];
+
+  buildPhase = ''
+    runHook preBuild
+    bash ./build.sh
+    runHook postBuild
+  '';
+
+  installPhase = ''
+    runHook preInstall
+    mkdir -p $out/bin
+    cp omenrgb $out/bin/omenrgb
+    runHook postInstall
+  '';
+
+  postInstall = ''
+    mkdir -p $out/etc/udev/rules.d
+    cp backlight.rules $out/etc/udev/rules.d/81-backlight.rules
+  '';
+
+  meta = with lib; {
+    description = "GUI for controlling RGB lighting on OMEN laptops for Linux";
+    homepage = "https://github.com/lemogne/omenrgb";
+    license = licenses.gpl3Only;
+    maintainers = with maintainers; [ ern775 ];
+    mainProgram = "omenrgb";
+    platforms = platforms.all;
+  };
+}
