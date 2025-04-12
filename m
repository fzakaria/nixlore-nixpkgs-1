From: "Vincent Dlugosch" <dlugoschvincent@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] dockerfile-language-server: 0.11.0 -> 0.14.1
Date: Sat, 12 Apr 2025 20:45:26 +0000
Message-ID: <398208.patch.7ca6f17bd12a@nixpkgs.nixlore.dev>
In-Reply-To: <398208@nixpkgs.nixlore.dev>
References: <398208@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/398208/commits/7ca6f17bd12aa5becff39b1a0e19506dc427c9c7
X-GitHub-Login: dlugoschvincent
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Update to use new features see:

https://github.com/rcjsuen/dockerfile-language-server/blob/v0.14.1/CHANGELOG.md

It is derived from dockerfile-language-server-nodejs which is still
using the old name. I am not sure if I should delete the old version or
not so I keep it for backwards compatibility. Also use tag instead of
rev to follow conventions laid out by fetchFromGithub.

chore: update alias

fix: description

chore: bring maintainers over

chore: remove old version
---
 .../package.nix                               | 35 ------------------
 .../do/dockerfile-language-server/package.nix | 36 +++++++++++++++++++
 pkgs/top-level/aliases.nix                    |  1 +
 3 files changed, 37 insertions(+), 35 deletions(-)
 delete mode 100644 pkgs/by-name/do/dockerfile-language-server-nodejs/package.nix
 create mode 100644 pkgs/by-name/do/dockerfile-language-server/package.nix

diff --git a/pkgs/by-name/do/dockerfile-language-server-nodejs/package.nix b/pkgs/by-name/do/dockerfile-language-server-nodejs/package.nix
deleted file mode 100644
index e4e481b9e988..000000000000
--- a/pkgs/by-name/do/dockerfile-language-server-nodejs/package.nix
+++ /dev/null
@@ -1,35 +0,0 @@
-{
-  lib,
-  buildNpmPackage,
-  fetchFromGitHub,
-}:
-
-buildNpmPackage rec {
-  pname = "dockerfile-language-server-nodejs";
-  version = "0.11.0";
-
-  src = fetchFromGitHub {
-    owner = "rcjsuen";
-    repo = "dockerfile-language-server-nodejs";
-    rev = "v${version}";
-    hash = "sha256-xhb540hXATfSo+O+BAYt4VWOa6QHLzKHoi0qKrdBVjw=";
-  };
-
-  preBuild = ''
-    npm run prepublishOnly
-  '';
-
-  npmDepsHash = "sha256-+u4AM6wzVMhfQisw/kcwg4u0rzrbbQeIIk6qBXUM+5I=";
-
-  meta = {
-    changelog = "https://github.com/rcjsuen/dockerfile-language-server-nodejs/blob/${src.rev}/CHANGELOG.md";
-    description = "Language server for Dockerfiles powered by Node.js, TypeScript, and VSCode technologies";
-    homepage = "https://github.com/rcjsuen/dockerfile-language-server-nodejs";
-    license = lib.licenses.mit;
-    mainProgram = "docker-langserver";
-    maintainers = with lib.maintainers; [
-      rvolosatovs
-      net-mist
-    ];
-  };
-}
diff --git a/pkgs/by-name/do/dockerfile-language-server/package.nix b/pkgs/by-name/do/dockerfile-language-server/package.nix
new file mode 100644
index 000000000000..4508fd42739c
--- /dev/null
+++ b/pkgs/by-name/do/dockerfile-language-server/package.nix
@@ -0,0 +1,36 @@
+{
+  lib,
+  buildNpmPackage,
+  fetchFromGitHub,
+}:
+
+buildNpmPackage rec {
+  pname = "dockerfile-language-server";
+  version = "0.14.1";
+
+  src = fetchFromGitHub {
+    owner = "rcjsuen";
+    repo = "dockerfile-language-server";
+    tag = "v${version}";
+    hash = "sha256-oPU9XVxD9GbXMWkeGKncriFi1oP3YlkWnjxzltaz/iU=";
+  };
+
+  preBuild = ''
+    npm run prepublishOnly
+  '';
+
+  npmDepsHash = "sha256-p5BBKoq+ANR8z4YWsjmKaNqkyQGETwG5OmdapasLk+c=";
+
+  meta = {
+    changelog = "https://github.com/rcjsuen/dockerfile-language-server/blob/${src.tag}/CHANGELOG.md";
+    description = "Language server for Dockerfiles powered by Node.js, TypeScript, and VSCode technologies";
+    homepage = "https://github.com/rcjsuen/dockerfile-language-server";
+    license = lib.licenses.mit;
+    mainProgram = "docker-langserver";
+    maintainers = with lib.maintainers; [
+      rvolosatovs
+      net-mist
+      dlugoschvincent
+    ];
+  };
+}
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index 60696df6976f..51bceb1e742e 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -774,6 +774,7 @@ mapAliases {
   docker-compose_1 = throw "'docker-compose_1' has been removed because it has been unmaintained since May 2021. Use docker-compose instead."; # Added 2024-07-29
   docker-distribution = distribution; # Added 2023-12-26
   docker-sync = throw "'docker-sync' has been removed because it was broken and unmaintained"; # Added 2025-08-26
+  dockerfile-language-server-nodejs = lib.warnOnInstantiate "'dockerfile-language-server-nodejs' has been renamed to 'dockerfile-language-server'" dockerfile-language-server; # Added 2025-09-12
   dolphin-emu-beta = dolphin-emu; # Added 2023-02-11
   dolphinEmu = throw "'dolphinEmu' has been renamed to/replaced by 'dolphin-emu'"; # Converted to throw 2024-10-17
   dolphinEmuMaster = throw "'dolphinEmuMaster' has been renamed to/replaced by 'dolphin-emu-beta'"; # Converted to throw 2024-10-17
