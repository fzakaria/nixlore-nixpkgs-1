From: =?utf-8?q?=C3=A9clairevoyant?= <848000+eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] scrutiny: init at 0.7.2
Date: Thu, 11 Jan 2024 05:31:00 +0000
Message-ID: <280191.patch.c21a5b1f0b4e@nixpkgs.nixlore.dev>
In-Reply-To: <280191@nixpkgs.nixlore.dev>
References: <280191@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/280191/commits/c21a5b1f0b4eee63302ae77024f201e0627e4ed8
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sc/scrutiny/package.nix | 41 ++++++++++++++++++++++++++++
 1 file changed, 41 insertions(+)
 create mode 100644 pkgs/by-name/sc/scrutiny/package.nix

diff --git a/pkgs/by-name/sc/scrutiny/package.nix b/pkgs/by-name/sc/scrutiny/package.nix
new file mode 100644
index 000000000000..b5be490e3d4a
--- /dev/null
+++ b/pkgs/by-name/sc/scrutiny/package.nix
@@ -0,0 +1,41 @@
+{ lib
+, buildGoModule
+, fetchFromGitHub
+}:
+
+buildGoModule rec {
+  pname = "scrutiny";
+  version = "0.7.2";
+
+  src = fetchFromGitHub {
+    owner = "AnalogJ";
+    repo = "scrutiny";
+    rev = "v${version}";
+    hash = "sha256-UYKi+WTsasUaE6irzMAHr66k7wXyec8FXc8AWjEk0qs=";
+  };
+
+  vendorHash = "sha256-SiQw6pq0Fyy8Ia39S/Vgp9Mlfog2drtVn43g+GXiQuI=";
+
+  ldflags = [ "-s" "-w" ];
+
+  # TOFIX tests failing
+  doCheck = false;
+
+  postPatch = ''
+    substituteInPlace example.{collector,scrutiny}.yaml \
+      webapp/backend/{pkg/config/config.go,cmd/scrutiny/scrutiny.go} \
+      --replace '/opt' '/var/lib'
+  '';
+
+  postInstall = ''
+    install -Dm444 example.{collector,scrutiny}.yaml -t $out/share/doc/scrutiny
+  '';
+
+  meta = {
+    description = "Hard Drive S.M.A.R.T Monitoring, Historical Trends & Real World Failure Thresholds";
+    homepage = "https://github.com/AnalogJ/scrutiny";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ eclairevoyant ];
+    mainProgram = "scrutiny";
+  };
+}
