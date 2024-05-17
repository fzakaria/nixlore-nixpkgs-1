From: "rucadi" <ruben.cano96@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ares-cli: init at 3.1.1
Date: Fri, 17 May 2024 15:41:15 +0000
Message-ID: <312465.patch.be9f031dac81@nixpkgs.nixlore.dev>
In-Reply-To: <312465@nixpkgs.nixlore.dev>
References: <312465@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/312465/commits/be9f031dac810b424b10956617b389df4526ed96
X-GitHub-Login: Rucadi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Gabriel Fontes <hi@m7.rs>

Updated the package to 3.1.1
Removed meta.platforms as this is set by buildNpmPackage

Signed-off-by: John Titor <50095635+JohnRTitor@users.noreply.github.com>
---
 pkgs/by-name/ar/ares-cli/package.nix | 38 ++++++++++++++++++++++++++++
 1 file changed, 38 insertions(+)
 create mode 100644 pkgs/by-name/ar/ares-cli/package.nix

diff --git a/pkgs/by-name/ar/ares-cli/package.nix b/pkgs/by-name/ar/ares-cli/package.nix
new file mode 100644
index 000000000000..9f602db97def
--- /dev/null
+++ b/pkgs/by-name/ar/ares-cli/package.nix
@@ -0,0 +1,38 @@
+{
+  lib,
+  buildNpmPackage,
+  fetchFromGitHub,
+  nix-update-script,
+}:
+buildNpmPackage rec {
+  pname = "ares-cli";
+  version = "3.1.1";
+  src = fetchFromGitHub {
+    owner = "webos-tools";
+    repo = "cli";
+    rev = "v${version}";
+    hash = "sha256-gMAGMg/hobV8WhqutDmYBjqjZqfAdw+EoJX7j8pux18=";
+  };
+
+  postPatch = ''
+    ln -s npm-shrinkwrap.json package-lock.json
+  '';
+
+  dontNpmBuild = true;
+  npmDepsHash = "sha256-3ZUlGJY0aEf7wBig75txlkA6a6JcdkphJILFfIGIN04=";
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    homepage = "https://webostv.developer.lge.com/develop/tools/cli-introduction";
+    description = "A collection of commands used for creating, packaging, installing, and launching web apps for LG webOS TV.";
+    longDescription = ''
+      webOS CLI (Command Line Interface) provides a collection of commands used for creating, packaging, installing,
+      and launching web apps in the command line environment. The CLI allows you to develop and test your app without using
+      a specific IDE.
+    '';
+    mainProgram = "ares";
+    license = lib.licenses.asl20;
+    maintainers = with lib.maintainers; [ rucadi ];
+  };
+}
