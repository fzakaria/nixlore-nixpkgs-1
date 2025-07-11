From: "Jeremy Fleischman" <jeremyfleischman@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] home-assistant-custom-lovelace-modules.opensprinkler-card: init at 1.13.2
Date: Fri, 11 Jul 2025 20:53:45 +0000
Message-ID: <424423.patch.f30fb5a08869@nixpkgs.nixlore.dev>
In-Reply-To: <424423@nixpkgs.nixlore.dev>
References: <424423@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/424423/commits/f30fb5a088698dc952f09bee722c56fde5f8b2e2
X-GitHub-Login: jfly
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

v1.13.2 is a pre-release
<https://github.com/rianadon/opensprinkler-card/releases/tag/v1.13.2>.
It includes a `package-lock.json`, which I requested upstream to
simplify packaging:
<https://github.com/rianadon/opensprinkler-card/issues/25>.
---
 .../opensprinkler-card/package.nix            | 38 +++++++++++++++++++
 1 file changed, 38 insertions(+)
 create mode 100644 pkgs/servers/home-assistant/custom-lovelace-modules/opensprinkler-card/package.nix

diff --git a/pkgs/servers/home-assistant/custom-lovelace-modules/opensprinkler-card/package.nix b/pkgs/servers/home-assistant/custom-lovelace-modules/opensprinkler-card/package.nix
new file mode 100644
index 000000000000..edd00418bde7
--- /dev/null
+++ b/pkgs/servers/home-assistant/custom-lovelace-modules/opensprinkler-card/package.nix
@@ -0,0 +1,38 @@
+{
+  lib,
+  buildNpmPackage,
+  fetchFromGitHub,
+  fetchurl,
+}:
+
+buildNpmPackage (finalAttrs: {
+  pname = "opensprinkler-card";
+  version = "1.13.2";
+
+  src = fetchFromGitHub {
+    owner = "rianadon";
+    repo = "opensprinkler-card";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-Ds5x/Ktughi1/jO3mSo0yALJoD+okl4W68EYlHqsMEg=";
+  };
+
+  makeCacheWritable = true;
+
+  npmDepsHash = "sha256-6zze/SzgZGaFOtGO/aEzX3JO+NdAI1H6nVuvILE74HI=";
+
+  installPhase = ''
+    runHook preInstall
+
+    mkdir $out
+    install -m0644 dist/opensprinkler-card.js $out
+
+    runHook postInstall
+  '';
+
+  meta = {
+    description = "Home Assistant card for collecting OpenSprinkler status";
+    homepage = "https://github.com/rianadon/opensprinkler-card";
+    license = lib.licenses.asl20;
+    maintainers = with lib.maintainers; [ jfly ];
+  };
+})
