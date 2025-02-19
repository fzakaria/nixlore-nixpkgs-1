From: "Ethan Carter Edwards" <ethan@ethancedwards.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pacman-game: init at 0-unstable-2017-01-30
Date: Wed, 19 Feb 2025 22:05:02 +0000
Message-ID: <383490.patch.8e075ab3a8f2@nixpkgs.nixlore.dev>
In-Reply-To: <383490@nixpkgs.nixlore.dev>
References: <383490@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/383490/commits/8e075ab3a8f28a9205f13bed451536d45759f7e1
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Ethan Carter Edwards <ethan@ethancedwards.com>
---
 pkgs/by-name/pa/pacman-game/package.nix | 34 +++++++++++++++++++++++++
 1 file changed, 34 insertions(+)
 create mode 100644 pkgs/by-name/pa/pacman-game/package.nix

diff --git a/pkgs/by-name/pa/pacman-game/package.nix b/pkgs/by-name/pa/pacman-game/package.nix
new file mode 100644
index 000000000000..4a2c7c43f0b4
--- /dev/null
+++ b/pkgs/by-name/pa/pacman-game/package.nix
@@ -0,0 +1,34 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "pacman-game";
+  version = "0-unstable-2017-01-30";
+
+  src = fetchFromGitHub {
+    owner = "justinjo";
+    repo = "pacman";
+    rev = "974db44b655270e5a6532c309ffb0eb2d3962e99";
+    hash = "sha256-2GwIv8XMbd8WZBaPp4tOblAzku49UilHmv6bG9A1y+4=";
+  };
+
+  installPhase = ''
+    runHook preInstall
+
+    install -Dm755 pacman $out/bin/pacman
+
+    runHook postInstall
+  '';
+
+  meta = {
+    description = "Command line pacman game";
+    homepage = "https://github.com/justinjo/Pacman";
+    license = lib.licenses.unlicense;
+    platforms = lib.platforms.darwin;
+    maintainers = with lib.maintainers; [ ethancedwards8 ];
+    mainProgram = "pacman";
+  };
+})
