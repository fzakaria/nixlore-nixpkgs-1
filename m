From: =?utf-8?q?Florent_Ulv=C3=A9?= <florent.ulve@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] podlet: init at version 0.3.0
Date: Thu, 10 Oct 2024 18:45:00 +0000
Message-ID: <347782.patch.04dbcb80268d@nixpkgs.nixlore.dev>
In-Reply-To: <347782@nixpkgs.nixlore.dev>
References: <347782@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/347782/commits/04dbcb80268d01ae184d7419a19b3ec9cd606af6
X-GitHub-Login: florentulve
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../virtualization/podlet/default.nix         | 22 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 ++
 2 files changed, 24 insertions(+)
 create mode 100644 pkgs/applications/virtualization/podlet/default.nix

diff --git a/pkgs/applications/virtualization/podlet/default.nix b/pkgs/applications/virtualization/podlet/default.nix
new file mode 100644
index 000000000000..8e2e21cdd39c
--- /dev/null
+++ b/pkgs/applications/virtualization/podlet/default.nix
@@ -0,0 +1,22 @@
+{ lib, fetchFromGitHub, rustPlatform }:
+
+rustPlatform.buildRustPackage rec {
+  pname = "podlet";
+  version = "v0.3.0";
+
+  src = fetchFromGitHub {
+    owner = "containers";
+    repo = pname;
+    rev = version;
+    hash = "sha256-STkYCaXBoQSmFKpMdsKzqFGXHh9s0jeGi5K2itj8jmc=";
+  };
+
+  cargoHash = "sha256-0V2DTpEjDgo+NQHw1d01g24zi6u1PxS4jB8LPfC6MP0=";
+
+  meta = {
+    description = "Podlet generates Podman Quadlet files from a Podman command, compose file, or existing object.";
+    homepage = "https://github.com/containers/podlet";
+    license = lib.licenses.mpl20;
+    maintainers = [ ];
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 489fe0a38e1a..f0e081fd18b1 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -11320,6 +11320,8 @@ with pkgs;
 
   podman-desktop = callPackage ../applications/virtualization/podman-desktop {};
 
+  podlet = callPackage ../applications/virtualization/podlet { };
+
   pods = callPackage ../applications/virtualization/pods { };
 
   pod2mdoc = callPackage ../tools/misc/pod2mdoc { };
