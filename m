From: "PerchunPak" <git@perchun.it>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] libcava: init at 0.10.3
Date: Thu, 26 Dec 2024 12:15:25 +0000
Message-ID: <368312.patch.2d25f7224f27@nixpkgs.nixlore.dev>
In-Reply-To: <368312@nixpkgs.nixlore.dev>
References: <368312@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/368312/commits/2d25f7224f2763e6d0bdc43c4b96b8110957bc27
X-GitHub-Login: PerchunPak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libcava/package.nix | 38 +++++++++++++++++++++++++++++
 1 file changed, 38 insertions(+)
 create mode 100644 pkgs/by-name/li/libcava/package.nix

diff --git a/pkgs/by-name/li/libcava/package.nix b/pkgs/by-name/li/libcava/package.nix
new file mode 100644
index 000000000000..4bb2d772936c
--- /dev/null
+++ b/pkgs/by-name/li/libcava/package.nix
@@ -0,0 +1,38 @@
+{
+  cava,
+  fetchFromGitHub,
+  nix-update-script,
+  meson,
+  ninja,
+}:
+cava.overrideAttrs (old: rec {
+  pname = "libcava";
+  # fork may not be updated when we update upstream
+  version = "0.10.3";
+
+  src = fetchFromGitHub {
+    owner = "LukashonakV";
+    repo = "cava";
+    tag = version;
+    hash = "sha256-ZDFbI69ECsUTjbhlw2kHRufZbQMu+FQSMmncCJ5pagg=";
+  };
+
+  nativeBuildInputs = old.nativeBuildInputs ++ [
+    meson
+    ninja
+  ];
+
+  # Automatically enable all optional dependencies
+  # (instead, Nix sets this option to "enabled" which
+  # forces all optional dependencies to be required
+  # or disabled individually)
+  mesonAutoFeatures = "auto";
+
+  dontVersionCheck = true; # no `bin/cava`
+  passthru.updateScript = nix-update-script { };
+
+  meta = old.meta // {
+    homepage = "https://github.com/LukashonakV/cava";
+    description = "Fork of CAVA to build it as a shared library";
+  };
+})
