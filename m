From: "Robin Krahl" <robin.krahl@ireas.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] nitrokey-udev-rules: init at 1.0.0
Date: Wed, 30 Oct 2024 22:50:24 +0000
Message-ID: <352481.patch.d43f004d1fe4@nixpkgs.nixlore.dev>
In-Reply-To: <352481@nixpkgs.nixlore.dev>
References: <352481@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/352481/commits/d43f004d1fe473a5e039c222ef25aaadeff98633
X-GitHub-Login: robinkrahl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixes: https://github.com/NixOS/nixpkgs/issues/351921
---
 .../ni/nitrokey-udev-rules/package.nix        | 31 +++++++++++++++++++
 pkgs/top-level/aliases.nix                    |  1 -
 2 files changed, 31 insertions(+), 1 deletion(-)
 create mode 100644 pkgs/by-name/ni/nitrokey-udev-rules/package.nix

diff --git a/pkgs/by-name/ni/nitrokey-udev-rules/package.nix b/pkgs/by-name/ni/nitrokey-udev-rules/package.nix
new file mode 100644
index 000000000000..91a559503682
--- /dev/null
+++ b/pkgs/by-name/ni/nitrokey-udev-rules/package.nix
@@ -0,0 +1,31 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "nitrokey-udev-rules";
+  version = "1.0.0";
+
+  src = fetchFromGitHub {
+    owner = "Nitrokey";
+    repo = "nitrokey-udev-rules";
+    rev = "v${finalAttrs.version}";
+    hash = "sha256-uq1+YQg+oe5UFphpy1AdxEYaPFyRle6ffYOPoU6Li28=";
+  };
+
+  installPhase = ''
+    install -D 41-nitrokey.rules -t $out/etc/udev/rules.d
+  '';
+
+  meta = with lib; {
+    description = "udev rules for Nitrokey devices";
+    homepage = "https://github.com/Nitrokey/nitrokey-udev-rules";
+    license = [ licenses.cc0 ];
+    maintainers = with maintainers; [
+      frogamic
+      robinkrahl
+    ];
+  };
+})
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index ac1e02b3ce72..37a6136ac365 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -804,7 +804,6 @@ mapAliases {
   neochat = libsForQt5.kdeGear.neochat; # added 2022-05-10
   newlibCross = newlib; # Added 2024-09-06
   newlib-nanoCross = newlib-nano; # Added 2024-09-06
-  nitrokey-udev-rules = libnitrokey; # Added 2023-03-25
   nix-direnv-flakes = nix-direnv;
   nix-ld-rs = nix-ld; # Added 2024-08-17
   nix-repl = throw (
