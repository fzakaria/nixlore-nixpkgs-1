From: "PowerUser64" <blake@blakenorth.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] lm4tools: init at 0.1.3
Date: Wed, 16 Oct 2024 02:26:16 +0000
Message-ID: <348944.patch.7a85a3efe24e@nixpkgs.nixlore.dev>
In-Reply-To: <348944@nixpkgs.nixlore.dev>
References: <348944@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/348944/commits/7a85a3efe24edf37587da3c83d4d0ea55f744874
X-GitHub-Login: PowerUser64
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/lm/lm4tools/package.nix | 39 ++++++++++++++++++++++++++++
 1 file changed, 39 insertions(+)
 create mode 100644 pkgs/by-name/lm/lm4tools/package.nix

diff --git a/pkgs/by-name/lm/lm4tools/package.nix b/pkgs/by-name/lm/lm4tools/package.nix
new file mode 100644
index 000000000000..8e585686737c
--- /dev/null
+++ b/pkgs/by-name/lm/lm4tools/package.nix
@@ -0,0 +1,39 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  libusb,
+  pkg-config,
+}:
+
+stdenv.mkDerivation rec {
+  pname = "lm4tools";
+  version = "0.1.3";
+
+  src = fetchFromGitHub {
+    owner = "utzig";
+    repo = "lm4tools";
+    rev = "v${version}";
+    hash = "sha256-ZjuCH/XjQEgg6KHAvb95/BkAy+C2OdbtBb/i6K30+uo=";
+  };
+
+  nativeBuildInputs = [
+    libusb
+    pkg-config
+  ];
+  # buildInputs = [ libusb ];
+
+  makeFlags = [ "PREFIX=$(out)" ];
+
+  meta = {
+    homepage = "https://github.com/utzig/lm4tools";
+    description = "Tools to enable multi-platform development on the TI Stellaris Launchpad boards.";
+    licenses = with lib.licenses; [
+      gpl2
+      bsdOriginal
+    ];
+    platforms = lib.platforms.linux;
+    mainProgram = "lm4flash";
+    maintainers = with lib.maintainers; [ PowerUser64 ];
+  };
+}
