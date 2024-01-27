From: "Thomas Gerbet" <thomas@gerbet.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] mqtt2prometheus: init at 0.1.7
Date: Sat, 27 Jan 2024 13:50:27 +0000
Message-ID: <284258.patch.83fec9e25fcc@nixpkgs.nixlore.dev>
In-Reply-To: <284258@nixpkgs.nixlore.dev>
References: <284258@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/284258/commits/83fec9e25fcc064aaec366fbacc2cf67dea869f9
X-GitHub-Login: LeSuisse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/hikhvar/mqtt2prometheus
---
 pkgs/by-name/mq/mqtt2prometheus/package.nix | 42 +++++++++++++++++++++
 1 file changed, 42 insertions(+)
 create mode 100644 pkgs/by-name/mq/mqtt2prometheus/package.nix

diff --git a/pkgs/by-name/mq/mqtt2prometheus/package.nix b/pkgs/by-name/mq/mqtt2prometheus/package.nix
new file mode 100644
index 000000000000..9d5555e2afb8
--- /dev/null
+++ b/pkgs/by-name/mq/mqtt2prometheus/package.nix
@@ -0,0 +1,42 @@
+{ fetchFromGitHub
+, buildGoModule
+, lib
+, testers
+, mqtt2prometheus
+}:
+buildGoModule rec {
+  pname = "mqtt2prometheus";
+  version = "0.1.7";
+
+  src = fetchFromGitHub {
+    owner = "hikhvar";
+    repo = "mqtt2prometheus";
+    rev = "v${version}";
+    hash = "sha256-D5AO6Qsz44ssmRu80PDiRjKSxkOUe4OSm+xtvyGkdUQ=";
+  };
+
+  vendorHash = "sha256-5P5J1HwlOFMaGj77k4jU8uJtm0XUIqdPT9abRcvHt2s=";
+
+  ldflags = [
+    "-s"
+    "-w"
+    "-X main.version=${version}"
+  ];
+
+  postInstall = ''
+    mv $out/bin/cmd $out/bin/mqtt2prometheus
+  '';
+
+  passthru = {
+    tests.version = testers.testVersion { package = mqtt2prometheus; };
+  };
+
+  meta = {
+    description = "MQTT to Prometheus gateway";
+    homepage = "https://github.com/hikhvar/mqtt2prometheus";
+    changelog = "https://github.com/hikhvar/mqtt2prometheus/releases/tag/v${version}";
+    license = lib.licenses.mit;
+    mainProgram = "mqtt2prometheus";
+    maintainers = with lib.maintainers; [ lesuisse ];
+  };
+}
