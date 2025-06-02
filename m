From: "Mirza Arnaut" <mirza.arnaut45@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] unibear: init at 0.4.2
Date: Mon, 02 Jun 2025 11:33:35 +0000
Message-ID: <413207.patch.638d95a41380@nixpkgs.nixlore.dev>
In-Reply-To: <413207@nixpkgs.nixlore.dev>
References: <413207@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/413207/commits/638d95a4138096ac7360f01d410129a82685306b
X-GitHub-Login: arunoruto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/un/unibear/package.nix | 57 +++++++++++++++++++++++++++++
 1 file changed, 57 insertions(+)
 create mode 100644 pkgs/by-name/un/unibear/package.nix

diff --git a/pkgs/by-name/un/unibear/package.nix b/pkgs/by-name/un/unibear/package.nix
new file mode 100644
index 000000000000..e9e089085220
--- /dev/null
+++ b/pkgs/by-name/un/unibear/package.nix
@@ -0,0 +1,57 @@
+{
+  lib,
+  stdenvNoCC,
+  fetchurl,
+}:
+let
+  os-arch-options = {
+    aarch64-darwin = {
+      name = "unibear-darwin_aarch64-apple-darwin";
+      hash = "sha256-kYfL+ou4SlZChiaNZOscSzGZSIdiZpJ3QnGBPgtpJ5U=";
+    };
+    aarch64-linux = {
+      name = "unibear-linux_aarch64-unknown-linux-gnu";
+      hash = "sha256-BYu4wvv80yThc9O3pUMCAGJQkaVzlVbgIvIXUf6hhro=";
+    };
+    x86_64-darwin = {
+      name = "unibear-darwin_x86_64-apple-darwin";
+      hash = "sha256-u7wDsHiFyRyQiIr05hMmtbEABzRuJsLFLPZdY1SKmG4=";
+    };
+    x86_64-linux = {
+      name = "unibear-linux_x86_64-unknown-linux-gnu";
+      hash = "sha256-4ahYZvdrRBIeI9+xV6SL+03JQALiq83hGmq5ZEZnIPA=";
+    };
+  };
+  name-hash =
+    os-arch-options."${stdenvNoCC.hostPlatform.system}"
+      or (throw "Unsupported system: ${stdenvNoCC.hostPlatform.system}");
+
+in
+stdenvNoCC.mkDerivation (finalAttrs: {
+  pname = "unibear";
+  version = "0.4.2";
+
+  src = fetchurl {
+    url = "https://github.com/kamilmac/unibear/releases/download/v${finalAttrs.version}/${name-hash.name}";
+    inherit (name-hash) hash;
+  };
+
+  dontUnpack = true;
+
+  installPhase = ''
+    runHook preInstall
+
+    install "$src" -Dm755 "$out"/bin/${finalAttrs.pname}
+
+    runHook postInstall
+  '';
+
+  meta = {
+    description = "Lean TUI AI assistant";
+    homepage = "https://github.com/kamilmac/unibear";
+    license = lib.licenses.mit;
+    mainProgram = "unibear";
+    platforms = lib.attrsets.mapAttrsToList (name: value: name) os-arch-options;
+    maintainers = with lib.maintainers; [ arunoruto ];
+  };
+})
