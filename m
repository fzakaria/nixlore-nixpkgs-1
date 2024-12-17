From: "Eric Bell" <mail@ericbell.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] noita-entangled-worlds: init at version 0.32.5
Date: Tue, 17 Dec 2024 02:56:55 +0000
Message-ID: <365769.patch.baeba6e0bd55@nixpkgs.nixlore.dev>
In-Reply-To: <365769@nixpkgs.nixlore.dev>
References: <365769@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/365769/commits/baeba6e0bd558185f475b5a02f007bfa06b25df1
X-GitHub-Login: Orbsa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../no/noita-entangled-worlds/package.nix     | 52 +++++++++++++++++++
 1 file changed, 52 insertions(+)
 create mode 100644 pkgs/by-name/no/noita-entangled-worlds/package.nix

diff --git a/pkgs/by-name/no/noita-entangled-worlds/package.nix b/pkgs/by-name/no/noita-entangled-worlds/package.nix
new file mode 100644
index 000000000000..786527e43df1
--- /dev/null
+++ b/pkgs/by-name/no/noita-entangled-worlds/package.nix
@@ -0,0 +1,52 @@
+{
+  lib,
+  stdenvNoCC,
+  fetchzip,
+  makeWrapper,
+  steam-run,
+}:
+
+stdenvNoCC.mkDerivation (finalAttrs: {
+  pname = "noita_entangled_worlds";
+  version = "0.32.5";
+
+  src = fetchzip {
+    url = "https://github.com/IntQuant/noita_entangled_worlds/releases/download/v${finalAttrs.version}/noita-proxy-linux.zip";
+    hash = "sha256-qvcSf82RqPoRVwVVWqMcQNEa03b/asLgBwD5hsbyBoE=";
+    stripRoot = false;
+  };
+
+  nativeBuildInputs = [
+    makeWrapper
+  ];
+
+  buildInputs = [
+    steam-run
+  ];
+
+  installPhase = ''
+    runHook preInstall
+    mkdir -p $out/bin
+    mkdir -p $out/libexec
+    cp noita_proxy.x86_64 $out/libexec/noita-proxy-bin
+    cp libsteam_api.so $out/libexec/
+
+    # Create a wrapper script that calls the binary from libexec
+    makeWrapper ${steam-run}/bin/steam-run $out/bin/noita-proxy \
+      --add-flags "$out/libexec/noita-proxy-bin"
+    runHook postInstall
+  '';
+
+  meta = {
+    changelog = "https://github.com/IntQuant/noita_entangled_worlds/releases/tag/v${finalAttrs.version}";
+    description = "True coop multiplayer mod for Noita";
+    homepage = "https://github.com/IntQuant/noita_entangled_worlds";
+    license = with lib.licenses; [
+      asl20
+      mit
+    ];
+    maintainers = with lib.maintainers; [ orbsa ];
+    platforms = lib.platforms.linux;
+    mainProgram = "noita-proxy";
+  };
+})
