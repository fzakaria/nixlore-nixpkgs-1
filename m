From: "liberodark" <liberodark@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] bewcloud: init at 1.4.11
Date: Tue, 24 Dec 2024 13:31:59 +0000
Message-ID: <367913.patch.5622211d5a40@nixpkgs.nixlore.dev>
In-Reply-To: <367913@nixpkgs.nixlore.dev>
References: <367913@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/367913/commits/5622211d5a40f9803a5da2577183c4089c670c0b
X-GitHub-Login: liberodark
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/be/bewcloud/package.nix | 54 ++++++++++++++++++++++++++++
 1 file changed, 54 insertions(+)
 create mode 100644 pkgs/by-name/be/bewcloud/package.nix

diff --git a/pkgs/by-name/be/bewcloud/package.nix b/pkgs/by-name/be/bewcloud/package.nix
new file mode 100644
index 000000000000..2f79b369e603
--- /dev/null
+++ b/pkgs/by-name/be/bewcloud/package.nix
@@ -0,0 +1,54 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  deno,
+  makeWrapper,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "bewcloud";
+  version = "1.4.11";
+
+  src = fetchFromGitHub {
+    owner = "bewcloud";
+    repo = "bewcloud";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-xh4XEO5kK1y8AdDE6jCW+j0Hj1PlxOlEN+E/IBDHDX8=";
+  };
+
+  nativeBuildInputs = [
+    makeWrapper
+    deno
+  ];
+
+  dontBuild = true;
+
+  installPhase = ''
+    runHook preInstall
+
+    mkdir -p $out/{bin,share/bewcloud}
+    cp -r . $out/share/bewcloud
+
+    makeWrapper ${deno}/bin/deno $out/bin/bewcloud \
+      --add-flags "run --allow-net --allow-read --allow-write --allow-env $out/share/bewcloud/main.ts"
+
+    cp $out/share/bewcloud/.env.sample $out/share/bewcloud/.env
+
+    runHook postInstall
+  '';
+
+  postInstall = ''
+    substituteInPlace $out/share/bewcloud/Makefile \
+      --replace-fail "deno run" "${deno}/bin/deno run"
+  '';
+
+  meta = {
+    description = "Simpler alternative to Nextcloud built with Fresh";
+    homepage = "https://bewcloud.com";
+    changelog = "https://github.com/Kagamma/tparted/releases/tag/${finalAttrs.version}";
+    license = lib.licenses.agpl3Only;
+    maintainers = with lib.maintainers; [ liberodark ];
+    mainProgram = "bewcloud";
+  };
+})
