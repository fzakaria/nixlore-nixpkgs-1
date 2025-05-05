From: "Jess" <jess@jessie.cafe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] particle-cli: init at 3.35.8
Date: Mon, 05 May 2025 23:01:08 +0000
Message-ID: <404510.patch.f75249b4ae46@nixpkgs.nixlore.dev>
In-Reply-To: <404510@nixpkgs.nixlore.dev>
References: <404510@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/404510/commits/f75249b4ae46c2f5c5f62665e96f3ca7d33a7c9f
X-GitHub-Login: ttrssreal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pa/particle-cli/package.nix | 47 ++++++++++++++++++++++++
 1 file changed, 47 insertions(+)
 create mode 100644 pkgs/by-name/pa/particle-cli/package.nix

diff --git a/pkgs/by-name/pa/particle-cli/package.nix b/pkgs/by-name/pa/particle-cli/package.nix
new file mode 100644
index 000000000000..7c408263745b
--- /dev/null
+++ b/pkgs/by-name/pa/particle-cli/package.nix
@@ -0,0 +1,47 @@
+{
+  lib,
+  buildNpmPackage,
+  fetchFromGitHub,
+  udev,
+  nix-update-script,
+}:
+
+buildNpmPackage (finalAttrs: {
+  pname = "particle-cli";
+  version = "3.35.8";
+
+  src = fetchFromGitHub {
+    owner = "particle-iot";
+    repo = "particle-cli";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-t4alWb6W6AHBAsyRGLBTmjB0JpfzKBQ+yt2LESuU7YE=";
+  };
+
+  npmDepsHash = "sha256-FEpj9u0KqQ+yLtwFgahun6AUSolbEiWjWstglD9yyQ8=";
+
+  buildInputs = [
+    udev
+  ];
+
+  dontNpmBuild = true;
+  dontNpmPrune = true;
+
+  postPatch = ''
+    ln -s npm-shrinkwrap.json package-lock.json
+  '';
+
+  postInstall = ''
+    install -D -t $out/etc/udev/rules.d \
+      $out/lib/node_modules/particle-cli/assets/50-particle.rules
+  '';
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Command Line Interface for Particle Cloud and devices";
+    homepage = "https://github.com/particle-iot/particle-cli";
+    maintainers = with lib.maintainers; [ jess ];
+    mainProgram = "particle";
+    license = lib.licenses.asl20;
+  };
+})
