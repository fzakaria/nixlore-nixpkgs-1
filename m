From: "natsukium" <tomoya.otabi@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] era: init at 0.1.3
Date: Sun, 15 Sep 2024 05:18:33 +0000
Message-ID: <341981.patch.4620fbd2d497@nixpkgs.nixlore.dev>
In-Reply-To: <341981@nixpkgs.nixlore.dev>
References: <341981@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/341981/commits/4620fbd2d497ff0d9b9e69a6310e5da3254a1152
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/er/era/package.nix | 45 +++++++++++++++++++++++++++++++++
 1 file changed, 45 insertions(+)
 create mode 100644 pkgs/by-name/er/era/package.nix

diff --git a/pkgs/by-name/er/era/package.nix b/pkgs/by-name/er/era/package.nix
new file mode 100644
index 000000000000..cbe15bd7b47e
--- /dev/null
+++ b/pkgs/by-name/er/era/package.nix
@@ -0,0 +1,45 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  deno,
+  makeWrapper,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "era";
+  version = "0.1.3";
+
+  src = fetchFromGitHub {
+    owner = "kyoheiu";
+    repo = "era";
+    rev = "refs/tags/v${finalAttrs.version}";
+    hash = "sha256-OOPVLY9kg4TmKSrpHgsOmAmeDPbX5df0bX51lA6DvcY=";
+  };
+
+  nativeBuildInputs = [ makeWrapper ];
+
+  dontBuild = true;
+
+  installPhase = ''
+    runHook preInstall
+
+    mkdir -p $out/{bin,lib}
+    cp -r $src/{src,LICENSE,README.md} $out/lib
+    makeWrapper ${lib.getExe deno} $out/bin/era \
+      --set DENO_NO_UPDATE_CHECK "1" \
+      --add-flags "run -A $out/lib/src/main.ts"
+
+    runHook postInstall
+  '';
+
+  meta = {
+    description = "Rainy clock in your terminal";
+    homepage = "https://github.com/kyoheiu/era";
+    changelog = "https://github.com/kyoheiu/era/releases/tag/v${finalAttrs.version}";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ natsukium ];
+    mainProgram = "era";
+    inherit (deno.meta) platforms;
+  };
+})
