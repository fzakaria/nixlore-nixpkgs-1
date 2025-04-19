From: "Sumner Evans" <me@sumnerevans.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 016/100] synapse-http-antispam: init at 0.3.0
Date: Sat, 19 Apr 2025 17:00:52 +0000
Message-ID: <400125.patch.b3e7526eedfa@nixpkgs.nixlore.dev>
In-Reply-To: <400125@nixpkgs.nixlore.dev>
References: <400125@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/400125/commits/b3e7526eedfa1b863bd5fac15e39a16545643c76
X-GitHub-Login: khabdrick
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/maunium/synapse-http-antispam/releases/tag/v0.3.0

Co-authored-by: Ethan Carter Edwards <ethan@ethancedwards.com>
Signed-off-by: Sumner Evans <me@sumnerevans.com>
---
 .../plugins/default.nix                       |  1 +
 .../plugins/synapse-http-antispam.nix         | 39 +++++++++++++++++++
 2 files changed, 40 insertions(+)
 create mode 100644 pkgs/by-name/ma/matrix-synapse-unwrapped/plugins/synapse-http-antispam.nix

diff --git a/pkgs/by-name/ma/matrix-synapse-unwrapped/plugins/default.nix b/pkgs/by-name/ma/matrix-synapse-unwrapped/plugins/default.nix
index 1f35ae050241..6736dbd6f313 100644
--- a/pkgs/by-name/ma/matrix-synapse-unwrapped/plugins/default.nix
+++ b/pkgs/by-name/ma/matrix-synapse-unwrapped/plugins/default.nix
@@ -7,4 +7,5 @@
   matrix-synapse-pam = callPackage ./pam.nix { };
   matrix-synapse-s3-storage-provider = callPackage ./s3-storage-provider.nix { };
   matrix-synapse-shared-secret-auth = callPackage ./shared-secret-auth.nix { };
+  synapse-http-antispam = callPackage ./synapse-http-antispam.nix { };
 }
diff --git a/pkgs/by-name/ma/matrix-synapse-unwrapped/plugins/synapse-http-antispam.nix b/pkgs/by-name/ma/matrix-synapse-unwrapped/plugins/synapse-http-antispam.nix
new file mode 100644
index 000000000000..f09938a98ec7
--- /dev/null
+++ b/pkgs/by-name/ma/matrix-synapse-unwrapped/plugins/synapse-http-antispam.nix
@@ -0,0 +1,39 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  hatchling,
+  matrix-synapse-unwrapped,
+  nix-update-script,
+  twisted,
+}:
+
+buildPythonPackage rec {
+  pname = "synapse-http-antispam";
+  version = "0.3.0";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "maunium";
+    repo = "synapse-http-antispam";
+    tag = "v${version}";
+    hash = "sha256-wWm23+3o+/nx3xGkyShJm28mDPTbOhPbKgW3WfuB0Ng=";
+  };
+
+  build-system = [ hatchling ];
+
+  pythonImportsCheck = [ "synapse_http_antispam" ];
+
+  buildInputs = [ matrix-synapse-unwrapped ];
+  dependencies = [ twisted ];
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Synapse module that forwards spam checking to an HTTP server";
+    homepage = "https://github.com/maunium/synapse-http-antispam";
+    changelog = "https://github.com/maunium/synapse-http-antispam/releases/tag/v${version}";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ sumnerevans ];
+  };
+}
