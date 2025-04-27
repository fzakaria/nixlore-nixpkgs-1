From: "Defelo" <mail@defelo.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] alertmanager-ntfy: init at 0-unstable-2025-02-24
Date: Sun, 27 Apr 2025 13:39:16 +0000
Message-ID: <402291.patch.9d728ce1ecbb@nixpkgs.nixlore.dev>
In-Reply-To: <402291@nixpkgs.nixlore.dev>
References: <402291@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/402291/commits/9d728ce1ecbb71d2d8b3d1bcca36d4d3867429df
X-GitHub-Login: Defelo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/al/alertmanager-ntfy/package.nix | 39 +++++++++++++++++++
 1 file changed, 39 insertions(+)
 create mode 100644 pkgs/by-name/al/alertmanager-ntfy/package.nix

diff --git a/pkgs/by-name/al/alertmanager-ntfy/package.nix b/pkgs/by-name/al/alertmanager-ntfy/package.nix
new file mode 100644
index 000000000000..36f8251683b2
--- /dev/null
+++ b/pkgs/by-name/al/alertmanager-ntfy/package.nix
@@ -0,0 +1,39 @@
+{
+  lib,
+  buildGoModule,
+  fetchFromGitHub,
+  nix-update-script,
+}:
+
+buildGoModule {
+  pname = "alertmanager-ntfy";
+  version = "0-unstable-2025-02-24";
+
+  src = fetchFromGitHub {
+    owner = "alexbakker";
+    repo = "alertmanager-ntfy";
+    rev = "4573b96077faf39c3d04df913e93d9ded1f1a16c";
+    hash = "sha256-JmXeDZBcbRDEaDVt7HuR9L9WZzrtqDrUMpHM7cHSQO0=";
+  };
+
+  vendorHash = "sha256-e1JAoDNm2+xB/bZcEGr5l4+va8GIg1R8pdj3d+/Y+UY=";
+
+  doInstallCheck = true;
+  installCheckPhase = ''
+    runHook preInstallCheck
+
+    $out/bin/alertmanager-ntfy --help > /dev/null
+
+    runHook postInstallCheck
+  '';
+
+  passthru.updateScript = nix-update-script { extraArgs = [ "--version=branch=master" ]; };
+
+  meta = {
+    description = "Forwards Prometheus Alertmanager notifications to ntfy.sh";
+    homepage = "https://github.com/alexbakker/alertmanager-ntfy";
+    license = lib.licenses.gpl3Only;
+    maintainers = with lib.maintainers; [ defelo ];
+    mainProgram = "alertmanager-ntfy";
+  };
+}
