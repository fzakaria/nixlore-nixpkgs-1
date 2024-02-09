From: "Louis Orleans" <louis@orleans.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] scrutiny-collector: init at 0.7.2
Date: Fri, 09 Feb 2024 21:21:31 +0000
Message-ID: <287582.patch.c93cb413b8ad@nixpkgs.nixlore.dev>
In-Reply-To: <287582@nixpkgs.nixlore.dev>
References: <287582@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/287582/commits/c93cb413b8ad66db0e74e5c2bcf29f5f204fa94e
X-GitHub-Login: dudeofawesome
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../by-name/sc/scrutiny-collector/package.nix | 31 +++++++++++++++++++
 1 file changed, 31 insertions(+)
 create mode 100644 pkgs/by-name/sc/scrutiny-collector/package.nix

diff --git a/pkgs/by-name/sc/scrutiny-collector/package.nix b/pkgs/by-name/sc/scrutiny-collector/package.nix
new file mode 100644
index 000000000000..7ac0d75f553c
--- /dev/null
+++ b/pkgs/by-name/sc/scrutiny-collector/package.nix
@@ -0,0 +1,31 @@
+{ lib, buildGoModule, fetchFromGitHub, makeWrapper, smartmontools }:
+
+buildGoModule rec {
+  pname = "scrutiny-collector";
+  version = "0.7.2";
+
+  src = fetchFromGitHub {
+    owner = "AnalogJ";
+    repo = "scrutiny";
+    rev = "v${version}";
+    hash = "sha256-UYKi+WTsasUaE6irzMAHr66k7wXyec8FXc8AWjEk0qs=";
+  };
+  subPackages = "collector/cmd/collector-metrics/collector-metrics.go";
+
+  nativeBuildInputs = [ makeWrapper ];
+
+  postInstall = ''
+    wrapProgram $out/bin/collector-metrics \
+        --set PATH ${lib.makeBinPath [ smartmontools ]}:/usr/sbin
+  '';
+
+  vendorHash = "sha256-SiQw6pq0Fyy8Ia39S/Vgp9Mlfog2drtVn43g+GXiQuI=";
+
+  meta = with lib; {
+    description = "Hard Drive S.M.A.R.T Monitoring, Historical Trends & Real World Failure Thresholds";
+    homepage = "https://github.com/AnalogJ/scrutiny";
+    changelog = "https://github.com/AnalogJ/scrutiny/releases/tag/v${version}";
+    license = licenses.mit;
+    maintainers = [ maintainers.dudeofawesome ];
+  };
+}
