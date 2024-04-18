From: "Kate Temkin" <k@ktemkin.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] ykush: init at 1.3.0
Date: Thu, 18 Apr 2024 21:40:58 +0000
Message-ID: <305150.patch.2c232c42a4f6@nixpkgs.nixlore.dev>
In-Reply-To: <305150@nixpkgs.nixlore.dev>
References: <305150@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/305150/commits/2c232c42a4f6a72ac00c71c1945072f2cf6329e6
X-GitHub-Login: ktemkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/yk/ykush/99-ykush.rules | 14 ++++++++
 pkgs/by-name/yk/ykush/package.nix    | 50 ++++++++++++++++++++++++++++
 2 files changed, 64 insertions(+)
 create mode 100644 pkgs/by-name/yk/ykush/99-ykush.rules
 create mode 100644 pkgs/by-name/yk/ykush/package.nix

diff --git a/pkgs/by-name/yk/ykush/99-ykush.rules b/pkgs/by-name/yk/ykush/99-ykush.rules
new file mode 100644
index 000000000000..34cfc1e87a57
--- /dev/null
+++ b/pkgs/by-name/yk/ykush/99-ykush.rules
@@ -0,0 +1,14 @@
+# Yepkit YKUSH3.
+SUBSYSTEMS=="usb", ATTRS{idVendor}=="04d8", ATTRS{idProduct}=="f11b", MODE="0666"
+
+# Yepkit YKUSH2.
+SUBSYSTEMS=="usb", ATTRS{idVendor}=="04d8", ATTRS{idProduct}=="efed", MODE="0666"
+
+# Yepkit YKUSHXs
+SUBSYSTEMS=="usb", ATTRS{idVendor}=="04d8", ATTRS{idProduct}=="f0cd", MODE="0666"
+
+# Yepkit YKUSH(1).
+SUBSYSTEMS=="usb", ATTRS{idVendor}=="04d8", ATTRS{idProduct}=="f2f7", MODE="0666"
+
+# Yepkit YKUSH-legacy.
+SUBSYSTEMS=="usb", ATTRS{idVendor}=="04d8", ATTRS{idProduct}=="0042", MODE="0666"
diff --git a/pkgs/by-name/yk/ykush/package.nix b/pkgs/by-name/yk/ykush/package.nix
new file mode 100644
index 000000000000..88c1c403295a
--- /dev/null
+++ b/pkgs/by-name/yk/ykush/package.nix
@@ -0,0 +1,50 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  libusb1,
+  runCommand,
+  gcc,
+}:
+stdenv.mkDerivation (final: {
+  pname = "ykushcmd";
+  version = "1.3.0";
+
+  buildInputs = [ libusb1 ];
+  nativeBuildInputs = [ gcc ];
+
+  src = fetchFromGitHub {
+    owner = "yepkit";
+    repo = "ykush";
+    rev = "v${final.version}";
+    hash = "sha256-ykZAuHk3zPiH20yMYPgq6kJv1LAhUko6jJfAqGREvWA=";
+  };
+
+  installPhase = ''
+    runHook preInstall
+
+    install -D bin/ykushcmd $out/bin/ykushcmd
+    install -Dm444 ${./99-ykush.rules} $out/lib/udev/rules.d/99_ykush.rules
+
+    runHook postInstall
+  '';
+
+  passthru.tests = {
+    # We can't run any actual tests without hardware, but we can at least check the binary.
+    run-only = runCommand "${final.pname}-test" ''
+      ${final}/bin/ykushcmd -h | grep YKUSHCMD
+    '';
+  };
+
+  meta = {
+    description = "Control utility for YepKit USB hubs.";
+    longDescription = ''
+      contols the features of YepKit USB hubs, allowing one to arbitrarily
+      turn ports on and off and otherwise control the hub.
+    '';
+    homepage = "https://github.com/Yepkit/ykush";
+    license = lib.licenses.asl20;
+    maintainers = with lib.maintainers; [ ktemkin ];
+    mainProgram = "ykushcmd";
+  };
+})
