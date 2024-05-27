From: "Patka" <patka@patka.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] readeck: init at 0.14.0
Date: Mon, 27 May 2024 14:08:11 +0000
Message-ID: <315096.patch.da1c83a15004@nixpkgs.nixlore.dev>
In-Reply-To: <315096@nixpkgs.nixlore.dev>
References: <315096@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/315096/commits/da1c83a150043837c3a76db3b0af4ebd71a0e68b
X-GitHub-Login: patka-123
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fi/file-compose/package.nix | 31 +++++++++++
 pkgs/by-name/re/readeck/package.nix      | 67 ++++++++++++++++++++++++
 2 files changed, 98 insertions(+)
 create mode 100644 pkgs/by-name/fi/file-compose/package.nix
 create mode 100644 pkgs/by-name/re/readeck/package.nix

diff --git a/pkgs/by-name/fi/file-compose/package.nix b/pkgs/by-name/fi/file-compose/package.nix
new file mode 100644
index 000000000000..092deab22beb
--- /dev/null
+++ b/pkgs/by-name/fi/file-compose/package.nix
@@ -0,0 +1,31 @@
+{
+  lib,
+  buildGoModule,
+  fetchFromGitea,
+}:
+let
+  pname = "file-compose";
+  version = "latest";
+in
+buildGoModule {
+  inherit pname version;
+
+  src = fetchFromGitea {
+    domain = "codeberg.org";
+    owner = "readeck";
+    repo = "file-compose";
+    rev = "afa938655d412556a0db74b202f9bcc1c40d8579";
+    hash = "sha256-rMANRqUQRQ8ahlxuH1sWjlGpNvbReBOXIkmBim/wU2o=";
+  };
+
+   vendorHash = "sha256-Qwixx3Evbf+53OFeS3Zr7QCkRMfgqc9hUA4eqEBaY0c=";
+
+    meta = {
+    description = "";
+    homepage = "https://codeberg.org/readeck/file-compose";
+    license = lib.licenses.agpl3Only;
+    mainProgram = "file-compose";
+    maintainers = with lib.maintainers; [ patka ];
+  };
+
+}
diff --git a/pkgs/by-name/re/readeck/package.nix b/pkgs/by-name/re/readeck/package.nix
new file mode 100644
index 000000000000..6da74a1f3e77
--- /dev/null
+++ b/pkgs/by-name/re/readeck/package.nix
@@ -0,0 +1,67 @@
+{
+  lib,
+  fetchFromGitea,
+  buildGoModule,
+  nodejs,
+  npmHooks,
+  fetchNpmDeps,
+  file-compose,
+}:
+
+let
+  pname = "readeck";
+  version = "0.14.0";
+
+  src = fetchFromGitea {
+    domain = "codeberg.org";
+    owner = "readeck";
+    repo = "readeck";
+    rev = version;
+    hash = "sha256-BDTz90q7xAu2N9Lzg5wAUL6xXJCyn++mjmB17LiKgcU=";
+  };
+
+  npmRoot = "web";
+in
+buildGoModule rec {
+  inherit pname version src npmRoot;
+
+  vendorHash = "sha256-Nt42/f7SWBmcKQLnZAeoY//PqbHpyP4TIOOKjn8ZTU4=";
+  npmDeps = fetchNpmDeps {
+    src = "${src}/${npmRoot}";
+    hash = "sha256-RK0v8B4FRQA6Ih5l9q25COLY8I6NaC1Nfr6v3r5iNa4=";
+  };
+  nativeBuildInputs = [
+    nodejs
+    file-compose
+    npmHooks.npmConfigHook
+  ];
+
+  preBuild = ''
+    npm --prefix="$npmRoot" run build
+    file-compose -format json docs/api/api.yaml docs/assets/api.json
+    go run ./tools/docs docs/src docs/assets
+  '';
+
+  doCheck = false;
+
+  buildPhase = ''
+    runHook preBuild
+    make build
+    runHook postBuild
+  '';
+
+  installPhase = ''
+    mkdir -p $out/bin
+    cp dist/readeck $out/bin   
+  '';
+
+
+  meta = {
+    changelog = "https://codeberg.org/readeck/readeck/releases/tag/${version}";
+    description = "Readeck is a simple web application that lets you save the precious readable content of web pages you like and want to keep forever";
+    homepage = "https://codeberg.org/readeck/readeck";
+    license = lib.licenses.agpl3Only;
+    mainProgram = "readeck";
+    maintainers = with lib.maintainers; [ patka ];
+  };
+}
