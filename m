From: "Maximilian Bosch" <mb@flyingcircus.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rabbitmqadmin-ng: init at 0.24.0
Date: Thu, 27 Feb 2025 12:34:55 +0000
Message-ID: <385541.patch.c7cd2eb574ee@nixpkgs.nixlore.dev>
In-Reply-To: <385541@nixpkgs.nixlore.dev>
References: <385541@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/385541/commits/c7cd2eb574ee3f8957702b56f48a3afa064cb3e0
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

See https://www.rabbitmq.com/docs/management-cli

This is the CLI upstream recommends to run management commands such as
declaring/viewing/deleting queues/users/etc..

(cherry picked from commit 66399dc7bfba27c2063e6e8ce7b7327636a5e61a)
---
 pkgs/by-name/ra/rabbitmqadmin-ng/package.nix | 43 ++++++++++++++++++++
 1 file changed, 43 insertions(+)
 create mode 100644 pkgs/by-name/ra/rabbitmqadmin-ng/package.nix

diff --git a/pkgs/by-name/ra/rabbitmqadmin-ng/package.nix b/pkgs/by-name/ra/rabbitmqadmin-ng/package.nix
new file mode 100644
index 000000000000..94b0884b74f6
--- /dev/null
+++ b/pkgs/by-name/ra/rabbitmqadmin-ng/package.nix
@@ -0,0 +1,43 @@
+{
+  rustPlatform,
+  lib,
+  fetchFromGitHub,
+  pkg-config,
+  openssl,
+}:
+
+rustPlatform.buildRustPackage rec {
+  pname = "rabbitmqadmin-ng";
+  version = "0.24.0";
+
+  src = fetchFromGitHub {
+    owner = "rabbitmq";
+    repo = "rabbitmqadmin-ng";
+    tag = "v${version}";
+    hash = "sha256-P6/M90LvvK4NQ7jiT84rROrzgQukJ8V+24naRBehhHQ";
+  };
+
+  useFetchCargoVendor = true;
+  cargoHash = "sha256-SODm95UOvsRIMI4WgV0Nk5UBtQU0lmcENoOcyhuGU9s=";
+
+  buildInputs = [ openssl ];
+  nativeBuildInputs = [ pkg-config ];
+
+  strictDeps = true;
+
+  # This requires a running rabbitmq instance to communicate with that needs
+  # to be set up by hand. It should be possible to run tests in the future
+  # if we ever add a `rabbitmqTestHook`, similar to the `postgresqlTestHook`.
+  doCheck = false;
+
+  meta = {
+    description = "Command line tool for RabbitMQ that uses the HTTP API";
+    maintainers = lib.teams.flyingcircus.members;
+    homepage = "https://www.rabbitmq.com/docs/management-cli";
+    license = with lib.licenses; [
+      mit
+      asl20
+    ];
+    mainProgram = "rabbitmqadmin";
+  };
+}
