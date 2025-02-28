From: "Thomas Gerbet" <thomas.gerbet@enalean.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] fleetctl: init at 4.64.1
Date: Fri, 28 Feb 2025 17:08:47 +0000
Message-ID: <385845.patch.6d116c0603cc@nixpkgs.nixlore.dev>
In-Reply-To: <385845@nixpkgs.nixlore.dev>
References: <385845@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/385845/commits/6d116c0603cc1060d5931c42c5a3fa8bec630923
X-GitHub-Login: LeSuisse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://fleetdm.com/guides/fleetctl

CLI tool for interacting with FleetDM.
---
 pkgs/by-name/fl/fleetctl/package.nix | 49 ++++++++++++++++++++++++++++
 1 file changed, 49 insertions(+)
 create mode 100644 pkgs/by-name/fl/fleetctl/package.nix

diff --git a/pkgs/by-name/fl/fleetctl/package.nix b/pkgs/by-name/fl/fleetctl/package.nix
new file mode 100644
index 000000000000..17f8b940a8c3
--- /dev/null
+++ b/pkgs/by-name/fl/fleetctl/package.nix
@@ -0,0 +1,49 @@
+{
+  lib,
+  buildGoModule,
+  fetchFromGitHub,
+  writableTmpDirAsHomeHook,
+  versionCheckHook,
+  stdenv,
+}:
+
+buildGoModule rec {
+  pname = "fleectl";
+  version = "4.64.1";
+
+  src = fetchFromGitHub {
+    owner = "fleetdm";
+    repo = "fleet";
+    tag = "fleet-v${version}";
+    hash = "sha256-cZ0YTFcyPt7NMZUDZCdlVPTuhwRy7mTp7JCdINqiwOM=";
+  };
+  vendorHash = "sha256-gFAotYho18Jn8MaFK6ShoMA1VLXVENcrASvHWZGFOFg=";
+
+  subPackages = [
+    "cmd/fleetctl"
+  ];
+
+  ldflags = [
+    "-X github.com/fleetdm/fleet/v4/server/version.appName=${pname}"
+    "-X github.com/fleetdm/fleet/v4/server/version.version=${version}"
+  ];
+
+  nativeCheckInputs = [
+    writableTmpDirAsHomeHook
+    versionCheckHook
+  ];
+
+  # Try to access /var/empty/.goquery/history subfolders
+  doCheck = !stdenv.hostPlatform.isDarwin;
+
+  meta = {
+    homepage = "https://github.com/fleetdm/fleet";
+    changelog = "https://github.com/fleetdm/fleet/releases/tag/fleet-v${version}";
+    description = "CLI tool for managing Fleet";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [
+      lesuisse
+    ];
+    mainProgram = "fleetctl";
+  };
+}
