From: "Ilan Joselevich" <personal@ilanjoselevich.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] home-assistant-custom-lovelace-modules.auto-entities: init at 1.15.1
Date: Tue, 20 May 2025 18:14:12 +0000
Message-ID: <409144.patch.c0b34e03b99b@nixpkgs.nixlore.dev>
In-Reply-To: <409144@nixpkgs.nixlore.dev>
References: <409144@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/409144/commits/c0b34e03b99b0913d9ac282a94e2239e5bfdf918
X-GitHub-Login: Kranzes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../auto-entities/package.nix                 | 35 +++++++++++++++++++
 1 file changed, 35 insertions(+)
 create mode 100644 pkgs/servers/home-assistant/custom-lovelace-modules/auto-entities/package.nix

diff --git a/pkgs/servers/home-assistant/custom-lovelace-modules/auto-entities/package.nix b/pkgs/servers/home-assistant/custom-lovelace-modules/auto-entities/package.nix
new file mode 100644
index 000000000000..c855d8857b47
--- /dev/null
+++ b/pkgs/servers/home-assistant/custom-lovelace-modules/auto-entities/package.nix
@@ -0,0 +1,35 @@
+{
+  lib,
+  buildNpmPackage,
+  fetchFromGitHub,
+}:
+
+buildNpmPackage rec {
+  pname = "auto-entities";
+  version = "1.15.1";
+
+  src = fetchFromGitHub {
+    owner = "thomasloven";
+    repo = "lovelace-auto-entities";
+    tag = "v${version}";
+    hash = "sha256-dGTbF7KO59Flw470i5U+0/ROEZYKe0KH9Y2R4JVyvd8=";
+  };
+
+  npmDepsHash = "sha256-OvXlCqD9KI4D9xsTY7morOzXsB+3w12METm2uvcO9h8=";
+
+  installPhase = ''
+    runHook preInstall
+
+    install -D auto-entities.js $out/auto-entities.js
+
+    runHook postInstall
+  '';
+
+  meta = with lib; {
+    description = "Automatically populate the entities-list of lovelace cards";
+    homepage = "https://github.com/thomasloven/lovelace-auto-entities";
+    changelog = "https://github.com/thomasloven/lovelace-auto-entities/releases/tag/v${version}";
+    license = lib.licenses.mit;
+    maintainers = with maintainers; [ kranzes ];
+  };
+}
