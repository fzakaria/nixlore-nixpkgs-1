From: "aleksana" <me@aleksana.moe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] live-chart: init at 1.10.0
Date: Sat, 17 Aug 2024 07:41:02 +0000
Message-ID: <335307.patch.c1be8ddb34c5@nixpkgs.nixlore.dev>
In-Reply-To: <335307@nixpkgs.nixlore.dev>
References: <335307@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/335307/commits/c1be8ddb34c5bdb2adda4e3f9dff2f8b5fe43c08
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/live-chart/package.nix | 50 ++++++++++++++++++++++++++
 1 file changed, 50 insertions(+)
 create mode 100644 pkgs/by-name/li/live-chart/package.nix

diff --git a/pkgs/by-name/li/live-chart/package.nix b/pkgs/by-name/li/live-chart/package.nix
new file mode 100644
index 000000000000..942fe3545562
--- /dev/null
+++ b/pkgs/by-name/li/live-chart/package.nix
@@ -0,0 +1,50 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  meson,
+  ninja,
+  pkg-config,
+  vala,
+  gtk4,
+  libgee,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "live-chart";
+  version = "1.10.0";
+
+  src = fetchFromGitHub {
+    owner = "lcallarec";
+    repo = "live-chart";
+    rev = finalAttrs.version;
+    hash = "sha256-SOZJ9sVrmsZybs5BVXWmqBJ/P7SZI/X8TGWHXGvXAU8=";
+  };
+
+  outputs = [
+    "out"
+    "dev"
+  ];
+
+  nativeBuildInputs = [
+    meson
+    ninja
+    pkg-config
+    vala
+  ];
+
+  buildInputs = [
+    gtk4
+    libgee
+  ];
+
+  strictDeps = true;
+
+  meta = {
+    description = "Real-time charting library for Vala and GTK4 based on Cairo";
+    homepage = "https://github.com/lcallarec/live-chart";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ aleksana ];
+    platforms = lib.platforms.unix;
+  };
+})
