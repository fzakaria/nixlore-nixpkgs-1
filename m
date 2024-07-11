From: "Defelo" <mail@defelo.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 06/19] piped-proxy: init at 0-unstable-2024-06-03
Date: Thu, 11 Jul 2024 02:34:12 +0000
Message-ID: <326238.patch.f9cb8d5963ca@nixpkgs.nixlore.dev>
In-Reply-To: <326238@nixpkgs.nixlore.dev>
References: <326238@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/326238/commits/f9cb8d5963ca60a66a8bb15cff6c597834415e31
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pi/piped-proxy/package.nix | 30 +++++++++++++++++++++++++
 1 file changed, 30 insertions(+)
 create mode 100644 pkgs/by-name/pi/piped-proxy/package.nix

diff --git a/pkgs/by-name/pi/piped-proxy/package.nix b/pkgs/by-name/pi/piped-proxy/package.nix
new file mode 100644
index 000000000000..74ea4c207229
--- /dev/null
+++ b/pkgs/by-name/pi/piped-proxy/package.nix
@@ -0,0 +1,30 @@
+{
+  lib,
+  rustPlatform,
+  fetchFromGitHub,
+  nixosTests,
+}:
+rustPlatform.buildRustPackage {
+  pname = "piped-proxy";
+  version = "0-unstable-2024-06-03";
+
+  src = fetchFromGitHub {
+    owner = "TeamPiped";
+    repo = "piped-proxy";
+    rev = "d1d1c0f0f21f18a01e7345d939c543bb8ffec0ce";
+    hash = "sha256-PJYUzSV0Pkvpvs8rAL28ysFkSUAlWf1Uig7aHx1Ma6o=";
+  };
+
+  cargoHash = "sha256-ET4rIXV30IKrkvivqwMAQWiwia9t4gghqJERHcFVfLk=";
+
+  passthru.tests = {
+    piped = nixosTests.piped;
+  };
+
+  meta = {
+    description = "A proxy for Piped written in Rust";
+    homepage = "https://github.com/TeamPiped/piped-proxy";
+    license = lib.licenses.agpl3Only;
+    maintainers = with lib.maintainers; [defelo];
+  };
+}
