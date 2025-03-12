From: "Defelo" <mail@defelo.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cloudflare-cli: init at 4.2.0
Date: Wed, 12 Mar 2025 10:43:43 +0000
Message-ID: <389184.patch.e7706ec0dfe4@nixpkgs.nixlore.dev>
In-Reply-To: <389184@nixpkgs.nixlore.dev>
References: <389184@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/389184/commits/e7706ec0dfe4248d85dc3e877b8783e696158b40
X-GitHub-Login: Defelo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/cl/cloudflare-cli/package.nix | 53 ++++++++++++++++++++++
 1 file changed, 53 insertions(+)
 create mode 100644 pkgs/by-name/cl/cloudflare-cli/package.nix

diff --git a/pkgs/by-name/cl/cloudflare-cli/package.nix b/pkgs/by-name/cl/cloudflare-cli/package.nix
new file mode 100644
index 000000000000..6e1ad3be90b0
--- /dev/null
+++ b/pkgs/by-name/cl/cloudflare-cli/package.nix
@@ -0,0 +1,53 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  fetchYarnDeps,
+  yarnConfigHook,
+  yarnInstallHook,
+  nodejs,
+  nix-update-script,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "cloudflare-cli";
+  version = "4.2.0";
+
+  src = fetchFromGitHub {
+    owner = "danielpigott";
+    repo = "cloudflare-cli";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-cT+cMekXhHKfFi+dH1dCA/YNBSyYePJIZBSkDMPZZ14=";
+  };
+
+  yarnOfflineCache = fetchYarnDeps {
+    yarnLock = finalAttrs.src + "/yarn.lock";
+    hash = "sha256-0SFXgaLQE/MkqC9id7DAiP422tEyTt2gpgpIdXViFBI=";
+  };
+
+  nativeBuildInputs = [
+    yarnConfigHook
+    yarnInstallHook
+    nodejs
+  ];
+
+  doInstallCheck = true;
+  installCheckPhase = ''
+    runHook preInstallCheck
+
+    $out/bin/cfcli --help >/dev/null
+
+    runHook postInstallCheck
+  '';
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "CLI for interacting with Cloudflare";
+    homepage = "https://github.com/danielpigott/cloudflare-cli";
+    changelog = "https://github.com/danielpigott/cloudflare-cli/releases/tag/v${finalAttrs.version}";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ defelo ];
+    mainProgram = "cfcli";
+  };
+})
