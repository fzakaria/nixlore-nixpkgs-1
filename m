From: "Jannik" <jannik@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] grafana-to-ntfy: init at 0-unstable-2024-10-04
Date: Sat, 05 Oct 2024 20:32:11 +0000
Message-ID: <346731.patch.e8207a15c0b7@nixpkgs.nixlore.dev>
In-Reply-To: <346731@nixpkgs.nixlore.dev>
References: <346731@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/346731/commits/e8207a15c0b7c6308af109ff2c6171bfcf2b5038
X-GitHub-Login: jeyemwey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gr/grafana-to-ntfy/package.nix | 37 +++++++++++++++++++++
 1 file changed, 37 insertions(+)
 create mode 100644 pkgs/by-name/gr/grafana-to-ntfy/package.nix

diff --git a/pkgs/by-name/gr/grafana-to-ntfy/package.nix b/pkgs/by-name/gr/grafana-to-ntfy/package.nix
new file mode 100644
index 000000000000..e7ae30204a13
--- /dev/null
+++ b/pkgs/by-name/gr/grafana-to-ntfy/package.nix
@@ -0,0 +1,37 @@
+{
+  lib,
+  stdenv,
+  rustPlatform,
+  fetchFromGitHub,
+  pkg-config,
+  openssl,
+  darwin,
+  ...
+}:
+rustPlatform.buildRustPackage {
+  pname = "grafana-to-ntfy";
+  version = "0-unstable-2024-10-04";
+
+  src = fetchFromGitHub {
+    owner = "kittyandrew";
+    repo = "grafana-to-ntfy";
+    rev = "325337f4dc2fe44427262f063f2a594cc226f55f";
+    sha256 = "sha256-zEm06aq44IcUXIrm9Upovmifu4INpLjE3dMXahHppwk=";
+  };
+
+  cargoHash = "sha256-IdONQaAgUBeuz5GNnJ0fSFG6X686QJsT7AiGUrLztt0=";
+
+  nativeBuildInputs = lib.optionals (stdenv.hostPlatform.isLinux) [ pkg-config ];
+
+  buildInputs =
+    lib.optionals (stdenv.hostPlatform.isLinux) [ openssl ]
+    ++ lib.optionals (stdenv.hostPlatform.isDarwin) [ darwin.apple_sdk.frameworks.Security ];
+
+  meta = {
+    description = "Bridge to bring Grafana Webhook alerts to ntfy.sh";
+    homepage = "https://github.com/kittyandrew/grafana-to-ntfy";
+    license = lib.licenses.agpl3Only;
+    maintainers = with lib.maintainers; [ jeyemwey ];
+    mainProgram = "grafana-to-ntfy";
+  };
+}
