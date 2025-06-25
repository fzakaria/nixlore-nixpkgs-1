From: "Niklas Korz" <niklas@niklaskorz.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/6] opentalk-web-frontend: init at 2.4.4
Date: Wed, 25 Jun 2025 15:24:36 +0000
Message-ID: <419925.patch.4ed7bf24b10d@nixpkgs.nixlore.dev>
In-Reply-To: <419925@nixpkgs.nixlore.dev>
References: <419925@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/419925/commits/4ed7bf24b10d23633747f22c8f1301d1af9e4ab9
X-GitHub-Login: niklaskorz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../op/opentalk-web-frontend/package.nix      | 86 +++++++++++++++++++
 1 file changed, 86 insertions(+)
 create mode 100644 pkgs/by-name/op/opentalk-web-frontend/package.nix

diff --git a/pkgs/by-name/op/opentalk-web-frontend/package.nix b/pkgs/by-name/op/opentalk-web-frontend/package.nix
new file mode 100644
index 000000000000..bdfe8645a05f
--- /dev/null
+++ b/pkgs/by-name/op/opentalk-web-frontend/package.nix
@@ -0,0 +1,86 @@
+{
+  lib,
+  stdenvNoCC,
+  fetchFromGitLab,
+  nodejs,
+  pnpm_10,
+  pnpmConfigHook,
+  fetchPnpmDeps,
+  opentalk-controller,
+}:
+stdenvNoCC.mkDerivation (finalAttrs: {
+  pname = "opentalk-web-frontend";
+  version = "2.4.4";
+
+  src = fetchFromGitLab {
+    domain = "gitlab.opencode.de";
+    owner = "opentalk";
+    repo = "web-frontend";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-DU0qgDvagkrijq7zwkS7btsB06pGy3uNBhwt/SJPCx0=";
+  };
+
+  postPatch = ''
+    # Tries to invoke git to get the commit hash.
+    # We replace it with the version tag as we only fetch a snapshot.
+    substituteInPlace app/vite.config.js \
+      --replace-fail 'getAppVersion()' '"${finalAttrs.version}"'
+  '';
+
+  nativeBuildInputs = [
+    nodejs
+    pnpmConfigHook
+    pnpm_10
+  ];
+
+  pnpmDeps = fetchPnpmDeps {
+    inherit (finalAttrs) pname version src;
+    pnpm = pnpm_10;
+    fetcherVersion = 3;
+    hash = "sha256-4cKhi73+Wm+IPHahvBVllBWRpW1dUjij2uJWw3GDUQQ=";
+  };
+
+  buildPhase = ''
+    runHook preBuild
+
+    # pnpmConfigHook only patches scripts in the root dir's node_modules
+    patchShebangs packages/rtk-rest-api/node_modules/{*,.*}
+
+    pnpm build
+
+    runHook postBuild
+  '';
+
+  doCheck = true;
+
+  checkPhase = ''
+    runHook preCheck
+
+    pnpm test:unit:ci
+
+    runHook postCheck
+  '';
+
+  installPhase = ''
+    runHook preInstall
+
+    mv dist $out
+
+    runHook postInstall
+  '';
+
+  passthru = {
+    inherit (opentalk-controller.passthru) updateScript;
+  };
+
+  meta = {
+    description = "Secure video conferencing solution that was designed with productivity, digital sovereignty and privacy in mind";
+    homepage = "https://gitlab.opencode.de/opentalk/web-frontend";
+    changelog = "https://gitlab.opencode.de/opentalk/web-frontend/-/blob/v${finalAttrs.version}/CHANGELOG.md";
+    license = lib.licenses.eupl12;
+    maintainers = with lib.maintainers; [
+      niklaskorz
+    ];
+    platforms = lib.platforms.all;
+  };
+})
