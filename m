From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] readeck: init at 0.17.1
Date: Mon, 20 Jan 2025 01:40:24 +0000
Message-ID: <375213.patch.e789fe2aab5b@nixpkgs.nixlore.dev>
In-Reply-To: <375213@nixpkgs.nixlore.dev>
References: <375213@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/375213/commits/e789fe2aab5bfb5e85baeca53dab61430a84399f
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-Authored-By: Patka <patka@patka.dev>
---
 pkgs/by-name/re/readeck/package.nix | 75 +++++++++++++++++++++++++++++
 1 file changed, 75 insertions(+)
 create mode 100644 pkgs/by-name/re/readeck/package.nix

diff --git a/pkgs/by-name/re/readeck/package.nix b/pkgs/by-name/re/readeck/package.nix
new file mode 100644
index 000000000000..43ad9b8f9412
--- /dev/null
+++ b/pkgs/by-name/re/readeck/package.nix
@@ -0,0 +1,75 @@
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
+buildGoModule rec {
+  pname = "readeck";
+  version = "0.17.1";
+
+  src = fetchFromGitea {
+    domain = "codeberg.org";
+    owner = "readeck";
+    repo = "readeck";
+    rev = version;
+    hash = "sha256-+GgjR1mxD93bFNaLeDuEefPlQEV9jNgFIo8jTAxphyo=";
+  };
+
+  npmDeps = fetchNpmDeps {
+    src = "${src}/web";
+    hash = "sha256-7fRSkXKAMEC7rFmSF50DM66SVhV68g93PMBjrtkd9/E=";
+  };
+
+  vendorHash = "sha256-O/ZrpT6wTtPwBDUCAmR0XHRgQmd46/MPvWNE0EvD3bg=";
+
+  nativeBuildInputs = [
+    nodejs
+    npmHooks.npmConfigHook
+  ];
+
+  npmRoot = "web";
+
+  NODE_PATH = "$npmDeps";
+
+  preBuild = ''
+    make web-build
+    ${lib.getExe file-compose} -format json docs/api/api.yaml docs/assets/api.json
+    go run ./tools/docs docs/src docs/assets
+  '';
+
+  tags = [
+    "netgo"
+    "osusergo"
+    "sqlite_omit_load_extension"
+    "sqlite_foreign_keys"
+    "sqlite_json1"
+    "sqlite_fts5"
+    "sqlite_secure_delete"
+  ];
+
+  ldflags = [
+    "-X"
+    "codeberg.org/readeck/readeck/configs.version=${version}"
+  ];
+
+  overrideModAttrs = oldAttrs: {
+    # Do not add `npmConfigHook` to `goModules`
+    nativeBuildInputs = lib.remove npmHooks.npmConfigHook oldAttrs.nativeBuildInputs;
+    # Do not run `preBuild` when building `goModules`
+    preBuild = null;
+  };
+
+  meta = {
+    changelog = "https://codeberg.org/readeck/readeck/releases/tag/${version}";
+    description = "Readeck is a simple web application that lets you save the precious readable content of web pages you like and want to keep forever";
+    homepage = "https://codeberg.org/readeck/readeck";
+    license = lib.licenses.agpl3Only;
+    mainProgram = "readeck";
+    maintainers = with lib.maintainers; [ ];
+  };
+}
