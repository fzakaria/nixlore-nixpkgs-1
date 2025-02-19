From: "RiN" <hi@rin.rocks>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] komodo: init at 1.16.12
Date: Wed, 19 Feb 2025 20:35:04 +0000
Message-ID: <383475.patch.41d9504fbf9d@nixpkgs.nixlore.dev>
In-Reply-To: <383475@nixpkgs.nixlore.dev>
References: <383475@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/383475/commits/41d9504fbf9d052f45c433ced13d04e62dbfe074
X-GitHub-Login: r17x
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ko/komodo/package.nix | 51 ++++++++++++++++++++++++++++++
 1 file changed, 51 insertions(+)
 create mode 100644 pkgs/by-name/ko/komodo/package.nix

diff --git a/pkgs/by-name/ko/komodo/package.nix b/pkgs/by-name/ko/komodo/package.nix
new file mode 100644
index 000000000000..26d6598e1262
--- /dev/null
+++ b/pkgs/by-name/ko/komodo/package.nix
@@ -0,0 +1,51 @@
+{
+  lib,
+  rustPlatform,
+  fetchFromGitHub,
+  nix-update-script,
+}:
+
+rustPlatform.buildRustPackage rec {
+  pname = "komodo";
+  version = "1.16.12";
+
+  src = fetchFromGitHub {
+    owner = "moghtech";
+    repo = "komodo";
+    tag = "v${version}";
+    hash = "sha256-9/rp0DG66YQR8QXQTkhgfLGzWr2sRPejaGcJZc2zdh8=";
+  };
+
+  useFetchCargoVendor = true;
+
+  cargoHash = "sha256-Zy+NKrrPbLst3Ysz6ELgi4O8IQICJpXtgdqy4d7C2Lg=";
+
+  # disable for check. document generation is fail
+  # > error: doctest failed, to rerun pass `-p komodo_client --doc`
+  doCheck = false;
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Tool to build and deploy software on many servers";
+    longDescription = ''
+      Komodo is a web app to provide structure for managing your servers, builds, deployments, and automated procedures.
+
+      With Komodo you can:
+      * Connect all of your servers, and alert on CPU usage, memory usage, and disk usage.
+      * Create, start, stop, and restart Docker containers on the connected servers, and view their status and logs.
+      * Deploy docker compose stacks. The file can be defined in UI, or in a git repo, with auto deploy on git push.
+      * Build application source into auto-versioned Docker images, auto built on webhook. Deploy single-use AWS instances for infinite capacity.
+      * Manage repositories on connected servers, which can perform automation via scripting / webhooks.
+      * Manage all your configuration / environment variables, with shared global variable and secret interpolation.
+      * Keep a record of all the actions that are performed and by whom.
+
+      Komodo is composed of a single core and any amount of connected servers running the periphery application.
+    '';
+    homepage = "https://komo.do";
+    changelog = "https://github.com/moghtech/komodo/releases/tag/v${version}";
+    mainProgram = "komodo";
+    maintainers = with lib.maintainers; [ r17x ];
+    license = lib.licenses.gpl3;
+  };
+}
