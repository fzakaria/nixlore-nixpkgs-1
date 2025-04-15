From: "PAEPCKE, Michael" <git@paepcke.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] encrypted-dns-server: init at 0.9.16
Date: Tue, 15 Apr 2025 06:29:23 +0000
Message-ID: <398775.patch.f90c1421718b@nixpkgs.nixlore.dev>
In-Reply-To: <398775@nixpkgs.nixlore.dev>
References: <398775@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/398775/commits/f90c1421718b174538d282b86e40cf94ed250499
X-GitHub-Login: paepckehh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../en/encrypted-dns-server/package.nix       | 46 +++++++++++++++++++
 1 file changed, 46 insertions(+)
 create mode 100644 pkgs/by-name/en/encrypted-dns-server/package.nix

diff --git a/pkgs/by-name/en/encrypted-dns-server/package.nix b/pkgs/by-name/en/encrypted-dns-server/package.nix
new file mode 100644
index 000000000000..dd8aa1a4c326
--- /dev/null
+++ b/pkgs/by-name/en/encrypted-dns-server/package.nix
@@ -0,0 +1,46 @@
+{
+  lib,
+  rustPlatform,
+  fetchFromGitHub,
+  pkg-config,
+  libsodium,
+  nix-update-script,
+  versionCheckHook,
+}:
+rustPlatform.buildRustPackage rec {
+  pname = "encrypted-dns-server";
+  version = "0.9.16";
+
+  src = fetchFromGitHub {
+    owner = "DNSCrypt";
+    repo = "encrypted-dns-server";
+    tag = version;
+    hash = "sha256-llBMOqmxEcysoBsRg5s1uqCyR6+ilTgBI7BaeSDVoEw=";
+  };
+
+  cargoHash = "sha256-33XcfiktgDG34aamw8X3y0QkybVENUJxLhx47WZUpFc=";
+
+  nativeBuildInputs = [ pkg-config ];
+
+  buildInputs = [ libsodium ];
+
+  env = {
+    SODIUM_USE_PKG_CONFIG = true;
+  };
+
+  passthru.updateScript = nix-update-script { };
+
+  nativeInstallCheckInputs = [ versionCheckHook ];
+  doInstallCheck = true;
+  versionCheckProgram = "${placeholder "out"}/bin/encrypted-dns";
+  versionCheckProgramArg = "--version";
+
+  meta = {
+    changelog = "https://github.com/DNSCrypt/encrypted-dns-server/releases/tag/${version}";
+    description = "An easy to install, high-performance, zero maintenance proxy to run an encrypted DNS server";
+    homepage = "https://github.com/DNSCrypt/encrypted-dns-server";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ paepcke ];
+    mainProgram = "encrypted-dns";
+  };
+}
