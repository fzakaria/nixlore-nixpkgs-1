From: "Oliver Davies" <oliver@oliverdavies.uk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] passmenu-otp: init at 0-unstable-2019-04-21
Date: Mon, 31 Mar 2025 22:21:11 +0000
Message-ID: <395028.patch.0fb2c445002c@nixpkgs.nixlore.dev>
In-Reply-To: <395028@nixpkgs.nixlore.dev>
References: <395028@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/395028/commits/0fb2c445002c6dc175d0d4ca2728e5dce14b6272
X-GitHub-Login: opdavies
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pa/passmenu-otp/package.nix | 41 ++++++++++++++++++++++++
 1 file changed, 41 insertions(+)
 create mode 100644 pkgs/by-name/pa/passmenu-otp/package.nix

diff --git a/pkgs/by-name/pa/passmenu-otp/package.nix b/pkgs/by-name/pa/passmenu-otp/package.nix
new file mode 100644
index 000000000000..6455681909fd
--- /dev/null
+++ b/pkgs/by-name/pa/passmenu-otp/package.nix
@@ -0,0 +1,41 @@
+{
+  stdenv,
+  lib,
+  pkgs,
+  fetchFromGitHub,
+}:
+
+stdenv.mkDerivation {
+  pname = "passmenu-otp";
+  version = "0-unstable-2019-04-21";
+
+  src = fetchFromGitHub {
+    owner = "petrmanek";
+    repo = "passmenu-otp";
+    rev = "2623a0845cc2bb68b636a743862693fce9ec8b02";
+    hash = "sha256-2EGomeK/p3uVfgho5xGR11ovJQ2q3cPZoFG+z88DyxA=";
+  };
+
+  buildInputs = with pkgs; [
+    dmenu
+    pass
+  ];
+
+  installPhase = ''
+    runHook preInstall
+
+    mkdir -p $out/bin
+    cp passmenu-otp $out/bin
+    chmod +x $out/bin/passmenu-otp
+
+    runHook postInstall
+  '';
+
+  meta = {
+    description = "Extension of passmenu, friendly to one-time passwords (OTP)";
+    homepage = "https://github.com/petrmanek/passmenu-otp";
+    mainProgram = "passmenu-otp";
+    maintainers = with lib.maintainers; [ opdavies ];
+    platforms = lib.platforms.unix;
+  };
+}
