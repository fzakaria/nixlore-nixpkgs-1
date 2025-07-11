From: "Jeremy Fleischman" <jeremyfleischman@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] home-assistant-custom-lovelace-modules.restriction-card: init at 1.2.19
Date: Fri, 11 Jul 2025 18:51:52 +0000
Message-ID: <424387.patch.089a8d87cb08@nixpkgs.nixlore.dev>
In-Reply-To: <424387@nixpkgs.nixlore.dev>
References: <424387@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/424387/commits/089a8d87cb089fc91f10adf9d559959886893506
X-GitHub-Login: jfly
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../restriction-card/package.nix              | 36 +++++++++++++++++++
 1 file changed, 36 insertions(+)
 create mode 100644 pkgs/servers/home-assistant/custom-lovelace-modules/restriction-card/package.nix

diff --git a/pkgs/servers/home-assistant/custom-lovelace-modules/restriction-card/package.nix b/pkgs/servers/home-assistant/custom-lovelace-modules/restriction-card/package.nix
new file mode 100644
index 000000000000..3c14c273d465
--- /dev/null
+++ b/pkgs/servers/home-assistant/custom-lovelace-modules/restriction-card/package.nix
@@ -0,0 +1,36 @@
+{
+  lib,
+  buildNpmPackage,
+  fetchFromGitHub,
+}:
+
+buildNpmPackage (finalAttrs: {
+  pname = "restriction-card";
+  version = "1.2.19";
+
+  src = fetchFromGitHub {
+    owner = "iantrich";
+    repo = "restriction-card";
+    tag = finalAttrs.version;
+    hash = "sha256-2scUSEpDPrMoos/QuOqXARAf1IL8P4gJaga7LRQ/67U=";
+  };
+
+  npmDepsHash = "sha256-9Hz+7Q4i5baIWxVIo6e8d5isvZWnJW2947q5Uk0Gm9w=";
+
+  installPhase = ''
+    runHook preInstall
+
+    mkdir $out
+    install -m0644 dist/restriction-card.js $out
+
+    runHook postInstall
+  '';
+
+  meta = {
+    changelog = "https://github.com/iantrich/restriction-card/releases/tag/${finalAttrs.src.tag}";
+    description = "Apply restrictions to Lovelace cards";
+    homepage = "https://github.com/iantrich/restriction-card";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ jfly ];
+  };
+})
