From: "Luka Blaskovic" <lblasc@tvbeat.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nats-surveyor: init at 0.5.4
Date: Wed, 01 May 2024 08:08:22 +0000
Message-ID: <308205.patch.9111146e6171@nixpkgs.nixlore.dev>
In-Reply-To: <308205@nixpkgs.nixlore.dev>
References: <308205@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/308205/commits/9111146e61710280d23cabfbb8b9e5183a47bff6
X-GitHub-Login: lblasc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/na/nats-surveyor/package.nix | 29 +++++++++++++++++++++++
 1 file changed, 29 insertions(+)
 create mode 100644 pkgs/by-name/na/nats-surveyor/package.nix

diff --git a/pkgs/by-name/na/nats-surveyor/package.nix b/pkgs/by-name/na/nats-surveyor/package.nix
new file mode 100644
index 000000000000..0d985dae0b21
--- /dev/null
+++ b/pkgs/by-name/na/nats-surveyor/package.nix
@@ -0,0 +1,29 @@
+{ lib, buildGoModule, fetchFromGitHub, }:
+buildGoModule rec {
+  pname = "nats-surveyor";
+  version = "0.5.4";
+
+  src = fetchFromGitHub {
+    owner = "nats-io";
+    repo = "nats-surveyor";
+    rev = "v${version}";
+    hash = "sha256-7HJgSwsB7m1Y6U2+ZMQ0JHHdLge5v7wLjH5chlhB0F0=";
+  };
+
+  vendorHash = "sha256-NjwUiommvCy5arr1QCcDjqnxuLwN3fsj3C1O6hZL2jw=";
+
+  meta = with lib; {
+    homepage = "https://github.com/nats-io/nats-surveyor";
+    description = "NATS Monitoring, Simplified.";
+    longDescription = ''
+      NATS surveyor polls the NATS server for Statz messages to
+      generate data for Prometheus. This allows a single exporter
+      to connect to any NATS server and get an entire picture of
+      a NATS deployment without requiring extra monitoring
+      components or sidecars.
+    '';
+    license = licenses.asl20;
+    maintainers = with maintainers; [ lblasc ];
+  };
+}
+
