From: "Krisztian Szabo" <thenonameguy24@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] graphql-inspector: init at 5.0.7
Date: Tue, 03 Dec 2024 22:21:37 +0000
Message-ID: <361574.patch.568972716244@nixpkgs.nixlore.dev>
In-Reply-To: <361574@nixpkgs.nixlore.dev>
References: <361574@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/361574/commits/568972716244e03727a29da0d889a14c4238f4bc
X-GitHub-Login: thenonameguy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gr/graphql-inspector/package.nix | 70 +++++++++++++++++++
 pkgs/development/node-packages/aliases.nix    |  1 +
 2 files changed, 71 insertions(+)
 create mode 100644 pkgs/by-name/gr/graphql-inspector/package.nix

diff --git a/pkgs/by-name/gr/graphql-inspector/package.nix b/pkgs/by-name/gr/graphql-inspector/package.nix
new file mode 100644
index 000000000000..2bdd8e3837fa
--- /dev/null
+++ b/pkgs/by-name/gr/graphql-inspector/package.nix
@@ -0,0 +1,70 @@
+{
+  stdenv,
+  nodejs,
+  fetchFromGitHub,
+  makeWrapper,
+  lib,
+  pnpm_9,
+  nix-update-script,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "graphql-inspector";
+  version = "5.0.7";
+
+  src = fetchFromGitHub {
+    owner = "kamilkisiela";
+    repo = "graphql-inspector";
+    rev = "release-1731490071726";
+    hash = "sha256-/wM00N5fJGbCXAP+RCJokAYoc33JXIl5dBX00jIV7/k=";
+  };
+
+  nativeBuildInputs = [
+    nodejs
+    pnpm_9.configHook
+    makeWrapper
+  ];
+
+  buildInputs = [ nodejs ];
+
+  pnpmDeps = pnpm_9.fetchDeps {
+    inherit (finalAttrs) pname version src;
+    hash = "sha256-NAuzQsFoiAtG5J+7lJq3ESbiEWOjsbZw7/7UhoL5tBc=";
+  };
+
+  buildPhase = ''
+    runHook preBuild
+    pnpm build
+    runHook postBuild
+  '';
+
+  preInstall = ''
+    rm node_modules/.modules.yaml
+  '';
+
+  installPhase = ''
+    runHook preInstall
+
+    mkdir -p $out/{bin,lib/graphql-inspector}
+    mv {packages,node_modules} $out/lib/graphql-inspector
+
+    makeWrapper $out/lib/graphql-inspector/packages/cli/dist/cjs/index.js $out/bin/graphql-inspector
+
+    runHook postInstall
+  '';
+
+  passthru = {
+    updateScript = nix-update-script { };
+  };
+
+  dontStrip = true;
+
+  meta = {
+    description = "Tooling for GraphQL. Compare GraphQL Schemas, check documents, find breaking changes, find similar types.";
+    homepage = "https://github.com/kamilkisiela/graphql-inspector";
+    changelog = "https://github.com/kamilkisiela/graphql-inspector/releases/tag/${finalAttrs.src.rev}";
+    license = lib.licenses.mit;
+    mainProgram = "graphql-inspector";
+    maintainers = with lib.maintainers; [ thenonameguy ];
+  };
+})
diff --git a/pkgs/development/node-packages/aliases.nix b/pkgs/development/node-packages/aliases.nix
index a65be6e33ae7..0212b06da61c 100644
--- a/pkgs/development/node-packages/aliases.nix
+++ b/pkgs/development/node-packages/aliases.nix
@@ -109,6 +109,7 @@ mapAliases {
   grammarly-languageserver = throw "grammarly-languageserver was removed because it requires EOL Node.js 16"; # added 2024-07-15
   inherit (pkgs) graphite-cli; # added 2024-01-25
   inherit (pkgs) graphqurl; # added 2023-08-19
+  inherit (pkgs) graphql-inspector; # added 2024-12-03
   gtop = pkgs.gtop; # added 2023-07-31
   hs-client = pkgs.hsd; # added 2023-08-20
   inherit (pkgs) hsd; # added 2023-08-19
