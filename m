From: "Francesco Carmelo Capria" <francesco@capria.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cassette-framework: init at 0.2.0
Date: Sat, 08 Feb 2025 17:12:32 +0000
Message-ID: <380406.patch.1d702cf8cb37@nixpkgs.nixlore.dev>
In-Reply-To: <380406@nixpkgs.nixlore.dev>
References: <380406@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/380406/commits/1d702cf8cb37604b1e4cad1068d86f36cf374f1e
X-GitHub-Login: fccapria
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../by-name/ca/cassette-framework/package.nix | 55 +++++++++++++++++++
 1 file changed, 55 insertions(+)
 create mode 100644 pkgs/by-name/ca/cassette-framework/package.nix

diff --git a/pkgs/by-name/ca/cassette-framework/package.nix b/pkgs/by-name/ca/cassette-framework/package.nix
new file mode 100644
index 000000000000..a592eb6d168b
--- /dev/null
+++ b/pkgs/by-name/ca/cassette-framework/package.nix
@@ -0,0 +1,55 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  cairo,
+  fontconfig,
+  libxkbcommon,
+  libxcb,
+  xcbutilwm,
+  xcbutilkeysyms,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "cassette-framework";
+  version = "0.2.0";
+
+  src = fetchFromGitHub {
+    owner = "fraawlen";
+    repo = "cassette";
+    tag = finalAttrs.version;
+    hash = "sha256-+SC/K2vHVXcGesc2AbJS+9rTxEZOoOwBnQZeLUITsjc=";
+  };
+
+  strictDeps = true;
+
+  buildInputs = [
+    libxkbcommon
+    cairo
+    fontconfig
+    libxcb
+    xcbutilwm
+    xcbutilkeysyms
+  ];
+
+  NIX_LDFLAGS = lib.optionals stdenv.isDarwin [
+    "-rpath"
+    "@loader_path/../lib"
+  ];
+
+  makeFlags = [ "PREFIX=$(out)" ];
+
+  passthru.updateScript = ''
+    nix-update
+  '';
+
+  meta = {
+    homepage = "https://github.com/fraawlen/cassette";
+    description = "POSIX application framework with a cassette-futurism aesthetic UI";
+    changelog = "https://github.com/fraawlen/cassette/releases/tag/${finalAttrs.version}";
+    license = lib.licenses.gpl3Plus;
+    platforms = lib.platforms.all;
+    badPlatforms = lib.platforms.darwin;
+    maintainers = with lib.maintainers; [ fccapria ];
+  };
+})
