From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/6] python313Packages.netbox-plugin-prometheus-sd: set version
Date: Sat, 04 Jan 2025 21:53:55 +0000
Message-ID: <370989.patch.2330b7c55698@nixpkgs.nixlore.dev>
In-Reply-To: <370989@nixpkgs.nixlore.dev>
References: <370989@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/370989/commits/2330b7c55698671603cf328bdc8420b69e285626
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/netbox-plugin-prometheus-sd/default.nix   | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/development/python-modules/netbox-plugin-prometheus-sd/default.nix b/pkgs/development/python-modules/netbox-plugin-prometheus-sd/default.nix
index 3d7a338be24c..75f5fb754ef4 100644
--- a/pkgs/development/python-modules/netbox-plugin-prometheus-sd/default.nix
+++ b/pkgs/development/python-modules/netbox-plugin-prometheus-sd/default.nix
@@ -21,6 +21,11 @@ buildPythonPackage rec {
     hash = "sha256-UtvSkqs2PN3uxCB78hJjh0lZ1WbZGjDpwlKyeAGpiEM=";
   };
 
+  postPatch = ''
+    substituteInPlace pyproject.toml \
+      --replace-fail 'version = "0.0.0"' 'version = "${version}"'
+  '';
+  
   build-system = [ poetry-core ];
 
   nativeCheckInputs = [ netbox ];
