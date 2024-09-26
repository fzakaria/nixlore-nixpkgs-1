From: "nanoyaki" <hanakretzer@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/5] lavalink: init at 4.0.8
Date: Thu, 26 Sep 2024 16:33:00 +0000
Message-ID: <344687.patch.4aa840d15418@nixpkgs.nixlore.dev>
In-Reply-To: <344687@nixpkgs.nixlore.dev>
References: <344687@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/344687/commits/4aa840d154189497419f9a0a19c0593945a0778c
X-GitHub-Login: nanoyaki
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/la/lavalink/package.nix | 52 ++++++++++++++++++++++++++++
 1 file changed, 52 insertions(+)
 create mode 100644 pkgs/by-name/la/lavalink/package.nix

diff --git a/pkgs/by-name/la/lavalink/package.nix b/pkgs/by-name/la/lavalink/package.nix
new file mode 100644
index 000000000000..1ca9d11765e2
--- /dev/null
+++ b/pkgs/by-name/la/lavalink/package.nix
@@ -0,0 +1,52 @@
+{
+  lib,
+  stdenv,
+  makeWrapper,
+  jdk21,
+  jdk ? jdk21,
+  fetchurl,
+  nixosTests,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "lavalink";
+  version = "4.0.8";
+
+  src = fetchurl {
+    url = "https://github.com/lavalink-devs/Lavalink/releases/download/${finalAttrs.version}/Lavalink.jar";
+    hash = "sha256-G4a9ltPq/L0vcazTQjStTlOOtwrBi37bYUNQHy5CV9Y=";
+  };
+
+  nativeBuildInputs = [
+    makeWrapper
+  ];
+
+  dontUnpack = true;
+
+  installPhase = ''
+    runHook preInstall
+
+    makeWrapper ${lib.getExe jdk} $out/bin/lavalink \
+      --add-flags "-jar $src"
+
+    runHook postInstall
+  '';
+
+  passthru.tests = { inherit (nixosTests) lavalink; };
+
+  meta = {
+    description = "Standalone audio sending node based on Lavaplayer and Koe";
+    longDescription = ''
+      A standalone audio sending node based on Lavaplayer and Koe. Allows for sending audio without it ever reaching any of your shards.
+
+      Being used in production by FredBoat, Dyno, LewdBot, and more.
+    '';
+    homepage = "https://lavalink.dev/";
+    changelog = "https://github.com/lavalink-devs/Lavalink/releases/tag/${finalAttrs.version}";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ nanoyaki ];
+    sourceProvenance = [ lib.sourceTypes.binaryBytecode ];
+    mainProgram = "lavalink";
+    inherit (jdk.meta) platforms;
+  };
+})
