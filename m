From: "Daniel Firth" <dan.firth@horizon-haskell.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] SDL3: init at 3.1.3
Date: Tue, 10 Dec 2024 14:51:45 +0000
Message-ID: <363938.patch.f1d4d0831a21@nixpkgs.nixlore.dev>
In-Reply-To: <363938@nixpkgs.nixlore.dev>
References: <363938@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/363938/commits/f1d4d0831a215d09e0e6678f2b9bbb4d6452713a
X-GitHub-Login: locallycompact
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sd/SDL3/package.nix | 29 +++++++++++++++++++++++++++++
 1 file changed, 29 insertions(+)
 create mode 100644 pkgs/by-name/sd/SDL3/package.nix

diff --git a/pkgs/by-name/sd/SDL3/package.nix b/pkgs/by-name/sd/SDL3/package.nix
new file mode 100644
index 000000000000..360a10e59483
--- /dev/null
+++ b/pkgs/by-name/sd/SDL3/package.nix
@@ -0,0 +1,29 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  cmake,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "SDL3";
+  version = "3.1.3";
+
+  src = fetchFromGitHub {
+    owner = "libsdl-org";
+    repo = "SDL";
+    rev = "preview-${finalAttrs.version}";
+    hash = "sha256-S7yRcLHMPgq6+gec8l+ESxp2dJ+6Po/UNsBUXptQzMQ=";
+  };
+
+  nativeBuildInputs = [ cmake ];
+
+  meta = with lib; {
+    description = "Cross-platform multimedia library";
+    homepage = "http://www.libsdl.org/";
+    changelog = "https://github.com/libsdl-org/SDL/releases/tag/preview-${finalAttrs.version}";
+    license = licenses.zlib;
+    platforms = platforms.all;
+    maintainers = lib.teams.sdl.members;
+  };
+})
