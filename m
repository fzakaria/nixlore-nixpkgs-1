From: "akotro" <akotronakis@hotmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] it-tools: init at 2024.10.22-7ca5933
Date: Mon, 21 Oct 2024 16:48:25 +0000
Message-ID: <350285.patch.8b66100d577d@nixpkgs.nixlore.dev>
In-Reply-To: <350285@nixpkgs.nixlore.dev>
References: <350285@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/350285/commits/8b66100d577d44f243fc9736e0126183efe77129
X-GitHub-Login: akotro
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/it/it-tools/package.nix | 52 ++++++++++++++++++++++++++++
 1 file changed, 52 insertions(+)
 create mode 100644 pkgs/by-name/it/it-tools/package.nix

diff --git a/pkgs/by-name/it/it-tools/package.nix b/pkgs/by-name/it/it-tools/package.nix
new file mode 100644
index 000000000000..75bba8012aaa
--- /dev/null
+++ b/pkgs/by-name/it/it-tools/package.nix
@@ -0,0 +1,52 @@
+{
+  stdenv,
+  lib,
+  fetchFromGitHub,
+  nodejs,
+  pnpm_8,
+}:
+stdenv.mkDerivation rec {
+  pname = "it-tools";
+  version = "2024.10.22-7ca5933";
+
+  src = fetchFromGitHub {
+    owner = "CorentinTh";
+    repo = "it-tools";
+    rev = "v${version}";
+    hash = "sha256-SQAZv+9tINRH10lewcuv8G2qwfulLOP8sGjX47LxeUk=";
+  };
+
+  nativeBuildInputs = [
+    nodejs
+    pnpm_8.configHook
+  ];
+
+  pnpmDeps = pnpm_8.fetchDeps {
+    inherit pname version src;
+    hash = "sha256-m1eXBE5rakcq8NGnPC9clAAvNJQrN5RuSQ94zfgGZxw=";
+  };
+
+  buildPhase = ''
+    runHook preBuild
+
+    pnpm build
+
+    runHook postBuild
+  '';
+
+  installPhase = ''
+    runHook preInstall
+
+    mkdir -p $out/lib
+    cp -R ./dist/* $out/lib/
+
+    runHook postInstall
+  '';
+
+  meta = {
+    description = "Self-hostable website containing handy tools for developers, with great UX";
+    homepage = "https://it-tools.tech/";
+    license = lib.licenses.gpl3Only;
+    maintainers = with lib.maintainers; [ akotro ];
+  };
+}
