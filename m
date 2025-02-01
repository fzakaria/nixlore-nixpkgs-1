From: "Ilan Joselevich" <personal@ilanjoselevich.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] grafana-to-ntfy: init at 0-unstable-2025-01-25
Date: Sat, 01 Feb 2025 22:26:32 +0000
Message-ID: <378675.patch.c9de7298d054@nixpkgs.nixlore.dev>
In-Reply-To: <378675@nixpkgs.nixlore.dev>
References: <378675@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/378675/commits/c9de7298d0543504351501a4de404e7b72da0a1e
X-GitHub-Login: Kranzes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/kittyandrew/grafana-to-ntfy
---
 pkgs/by-name/gr/grafana-to-ntfy/package.nix | 30 +++++++++++++++++++++
 1 file changed, 30 insertions(+)
 create mode 100644 pkgs/by-name/gr/grafana-to-ntfy/package.nix

diff --git a/pkgs/by-name/gr/grafana-to-ntfy/package.nix b/pkgs/by-name/gr/grafana-to-ntfy/package.nix
new file mode 100644
index 000000000000..d269f75c44f8
--- /dev/null
+++ b/pkgs/by-name/gr/grafana-to-ntfy/package.nix
@@ -0,0 +1,30 @@
+{
+  lib,
+  rustPlatform,
+  fetchFromGitHub,
+}:
+
+rustPlatform.buildRustPackage {
+  pname = "grafana-to-ntfy";
+  version = "0-unstable-2025-01-25";
+
+  src = fetchFromGitHub {
+    owner = "kittyandrew";
+    repo = "grafana-to-ntfy";
+    rev = "64d11f553776bbf7695d9febd74da1bad659352d";
+    hash = "sha256-GO9VE9wymRk+QKGFyDpd0wS9GCY3pjpFUe37KIcnKxc=";
+  };
+
+  useFetchCargoVendor = true;
+
+  cargoHash = "sha256-w4HSxdihElPz0q05vWjajQ9arZjAzd82L0kEKk1Uk8s=";
+
+  meta = {
+    description = "Grafana-to-ntfy (ntfy.sh) alerts channel";
+    homepage = "https://github.com/kittyandrew/grafana-to-ntfy";
+    license = lib.licenses.agpl3Only;
+    platforms = lib.platforms.linux;
+    maintainers = with lib.maintainers; [ kranzes ];
+    mainProgram = "grafana-to-ntfy";
+  };
+}
