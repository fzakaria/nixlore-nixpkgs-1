From: "Marie Ramlow" <me@nycode.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] renovate: init at 37.393.0
Date: Thu, 06 Jun 2024 13:53:31 +0000
Message-ID: <317760.patch.44f33592ca4a@nixpkgs.nixlore.dev>
In-Reply-To: <317760@nixpkgs.nixlore.dev>
References: <317760@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/317760/commits/44f33592ca4aae780d886edd3ec494c3350d6f59
X-GitHub-Login: NyCodeGHG
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/re/renovate/package.nix | 53 ++++++++++++++++++++++++++++
 1 file changed, 53 insertions(+)
 create mode 100644 pkgs/by-name/re/renovate/package.nix

diff --git a/pkgs/by-name/re/renovate/package.nix b/pkgs/by-name/re/renovate/package.nix
new file mode 100644
index 000000000000..d00850e1cd26
--- /dev/null
+++ b/pkgs/by-name/re/renovate/package.nix
@@ -0,0 +1,53 @@
+{ fetchFromGitHub,
+  nodejs_20,
+  pnpm_9,
+  stdenvNoCC,
+  lib,
+}:
+
+let
+  nodejs = nodejs_20;
+  pnpm = pnpm_9;
+in
+
+stdenvNoCC.mkDerivation (finalAttrs: {
+  pname = "renovate";
+  version = "37.393.0";
+
+  src = fetchFromGitHub {
+    owner = "renovatebot";
+    repo = "renovate";
+    rev = "refs/tags/${finalAttrs.version}";
+    hash = "sha256-YgxcGNMgmwrausdR7kvG1NiyQPn0FcCq/isf9qUDCFY=";
+  };
+
+  nativeBuildInputs = [
+    nodejs
+    pnpm.configHook
+  ];
+
+  # renovate pins their pnpm version, this bypasses the check
+  COREPACK_ENABLE_STRICT = "0";
+
+  buildPhase = ''
+    runHook preBuild
+
+    pnpm run build
+
+    runHook postBuild
+  '';
+
+  installPhase = ''
+    runHook preInstall
+
+    mkdir -p $out
+    pnpm deploy --offline --filter renovate --ignore-script --prod --force $out
+
+    runHook postInstall
+  '';
+
+  pnpmDeps = pnpm.fetchDeps {
+    inherit (finalAttrs) pname version src;
+    hash = "sha256-Zbe561q6xDKDIN+E/2eyQMz2GtpPvJEv2pAauMa+8pE=";
+  };
+})
