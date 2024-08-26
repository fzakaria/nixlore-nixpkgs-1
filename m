From: "Cameron Dugan" <cameron.dugan@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] jumper: init at 0-unstable-2024-08-26
Date: Mon, 26 Aug 2024 15:15:01 +0000
Message-ID: <337490.patch.199acd6d8c62@nixpkgs.nixlore.dev>
In-Reply-To: <337490@nixpkgs.nixlore.dev>
References: <337490@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/337490/commits/199acd6d8c62814497b07c77bd6c27b17c849890
X-GitHub-Login: camerondugan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

added back install phase

switched to install

made changes suggested by TomasSajt

Update description in package.nix

Co-authored-by: Fernando Rodrigues <alpha@sigmasquadron.net>
---
 pkgs/by-name/ju/jumper/package.nix | 38 ++++++++++++++++++++++++++++++
 1 file changed, 38 insertions(+)
 create mode 100644 pkgs/by-name/ju/jumper/package.nix

diff --git a/pkgs/by-name/ju/jumper/package.nix b/pkgs/by-name/ju/jumper/package.nix
new file mode 100644
index 000000000000..7ef710d95033
--- /dev/null
+++ b/pkgs/by-name/ju/jumper/package.nix
@@ -0,0 +1,38 @@
+{
+  stdenv,
+  fetchFromGitHub,
+  which,
+  fzf,
+  lib,
+}:
+stdenv.mkDerivation (finalAttrs: {
+  pname = "jumper";
+  version = "0-unstable-2024-08-26";
+  src = fetchFromGitHub {
+    owner = "homerours";
+    repo = "jumper";
+    rev = "264f291754a99ea4aa44d05e6a1a0f4b9159fc8c";
+    hash = "sha256-6++r0mBrV+KhQc7WRiKd8l52CKJUcvzPFqe4S6O6J84=";
+  };
+
+  nativeBuildInputs = [
+    which # removes comp warning
+  ];
+
+  installPhase = ''
+    runHook preInstall
+
+    install -Dm755 jumper -T $out/bin/jumper
+
+    runHook postInstall
+  '';
+
+  meta = {
+    mainProgram = "jumper";
+    description = "Jump into directories and files that you frequently visit";
+    homepage = "https://github.com/homerours/jumper";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ camerondugan ];
+    platforms = lib.platforms.unix;
+  };
+})
