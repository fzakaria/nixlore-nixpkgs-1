From: "qubitnano" <146656568+qubitnano@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] sdl_gamecontrollerdb: init at 0-unstable-2025-06-14
Date: Sun, 13 Oct 2024 21:31:46 +0000
Message-ID: <348358.patch.f4841c2e68ab@nixpkgs.nixlore.dev>
In-Reply-To: <348358@nixpkgs.nixlore.dev>
References: <348358@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/348358/commits/f4841c2e68ab892760a610fa61508ed93410cec9
X-GitHub-Login: qubitnano
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../sd/sdl_gamecontrollerdb/package.nix       | 40 +++++++++++++++++++
 1 file changed, 40 insertions(+)
 create mode 100644 pkgs/by-name/sd/sdl_gamecontrollerdb/package.nix

diff --git a/pkgs/by-name/sd/sdl_gamecontrollerdb/package.nix b/pkgs/by-name/sd/sdl_gamecontrollerdb/package.nix
new file mode 100644
index 000000000000..e3b59013fcec
--- /dev/null
+++ b/pkgs/by-name/sd/sdl_gamecontrollerdb/package.nix
@@ -0,0 +1,40 @@
+{
+  lib,
+  stdenvNoCC,
+  fetchFromGitHub,
+  unstableGitUpdater,
+}:
+
+stdenvNoCC.mkDerivation (finalAttrs: {
+  pname = "sdl_gamecontrollerdb";
+  version = "0-unstable-2025-06-14";
+
+  src = fetchFromGitHub {
+    owner = "mdqinc";
+    repo = "SDL_GameControllerDB";
+    rev = "79b8ea1035256740c22fb1686fa0c77d201fe45f";
+    hash = "sha256-pFzIvTlcQW9wGiuMcH6chm6kzE2LLcPgPiSgWbDvgUk=";
+  };
+
+  dontBuild = true;
+  dontConfigure = true;
+
+  installPhase = ''
+    runHook preInstall
+
+    install -Dm644 gamecontrollerdb.txt -t $out/share
+    install -Dm644 LICENSE -t $out/share/licenses/sdl_gamecontrollerdb
+
+    runHook postInstall
+  '';
+
+  passthru.updateScript = unstableGitUpdater { };
+
+  meta = {
+    description = "Community sourced database of game controller mappings to be used with SDL2 and SDL3 Game Controller functionality";
+    homepage = "https://github.com/mdqinc/SDL_GameControllerDB";
+    license = lib.licenses.zlib;
+    maintainers = with lib.maintainers; [ qubitnano ];
+    platforms = lib.platforms.all;
+  };
+})
