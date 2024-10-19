From: "NotAShelf" <raf@notashelf.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] equicord: init at 1.10.4
Date: Sat, 19 Oct 2024 21:01:25 +0000
Message-ID: <349863.patch.c6df108b6a1a@nixpkgs.nixlore.dev>
In-Reply-To: <349863@nixpkgs.nixlore.dev>
References: <349863@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/349863/commits/c6df108b6a1a3fdcbe605d2f23d6f1832da0ec10
X-GitHub-Login: NotAShelf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/eq/equicord/package.nix | 63 ++++++++++++++++++++++++++++
 1 file changed, 63 insertions(+)
 create mode 100644 pkgs/by-name/eq/equicord/package.nix

diff --git a/pkgs/by-name/eq/equicord/package.nix b/pkgs/by-name/eq/equicord/package.nix
new file mode 100644
index 000000000000..1e1772934fb0
--- /dev/null
+++ b/pkgs/by-name/eq/equicord/package.nix
@@ -0,0 +1,63 @@
+{
+  fetchFromGitHub,
+  git,
+  lib,
+  nodejs,
+  pnpm_9,
+  stdenv,
+  buildWebExtension ? false,
+}:
+stdenv.mkDerivation (finalAttrs: {
+  pname = "equicord";
+  version = "1.10.4"; # from package.json
+
+  src = fetchFromGitHub {
+    owner = "Equicord";
+    repo = "Equicord";
+    rev = "440b68ea82b6fd44bf5ec70b759a0207ee9f4ca7";
+    hash = "sha256-9GIw8g2HZ6/5Lb4gtDyuBqZWi5YK5Uz0lo+u+LrIZwI=";
+  };
+
+  pnpmDeps = pnpm_9.fetchDeps {
+    inherit (finalAttrs) pname version src;
+    hash = "sha256-kGLF6uIr0xxlB5LaSqKiBKESbmWN7PzDErrCmiT6vXA=";
+  };
+
+  nativeBuildInputs = [
+    git
+    nodejs
+    pnpm_9.configHook
+  ];
+
+  env = {
+    EQUICORD_REMOTE = "${finalAttrs.src.owner}/${finalAttrs.src.repo}";
+    EQUICORD_HASH = "${finalAttrs.src.rev}";
+  };
+
+  buildPhase = ''
+    runHook preBuild
+
+    pnpm run ${if buildWebExtension then "buildWeb" else "build"} \
+      -- --standalone --disable-updater
+
+    runHook postBuild
+  '';
+
+  installPhase = ''
+    runHook preInstall
+
+    cp -r dist/${lib.optionalString buildWebExtension "chromium-unpacked/"} $out
+
+    runHook postInstall
+  '';
+
+  meta = {
+    description = "The other cutest Discord client mod";
+    homepage = "https://github.com/Equicord/Equicord";
+    license = lib.licenses.gpl3Only;
+    platforms = lib.platforms.linux;
+    maintainers = [
+      lib.maintainers.NotAShelf
+    ];
+  };
+})
