From: "fidgetingbits" <fidgetingbits@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] decktape: init at 3.14.0
Date: Mon, 18 Nov 2024 23:44:35 +0000
Message-ID: <357118.patch.5cb3a67038e2@nixpkgs.nixlore.dev>
In-Reply-To: <357118@nixpkgs.nixlore.dev>
References: <357118@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/357118/commits/5cb3a67038e22a948f974a96d69b1a25ea346424
X-GitHub-Login: fidgetingbits
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/de/decktape/package.nix | 43 ++++++++++++++++++++++++++++
 1 file changed, 43 insertions(+)
 create mode 100644 pkgs/by-name/de/decktape/package.nix

diff --git a/pkgs/by-name/de/decktape/package.nix b/pkgs/by-name/de/decktape/package.nix
new file mode 100644
index 000000000000..7f5a1bf304e0
--- /dev/null
+++ b/pkgs/by-name/de/decktape/package.nix
@@ -0,0 +1,43 @@
+{
+  fetchFromGitHub,
+  buildNpmPackage,
+  lib,
+  chromium,
+}:
+buildNpmPackage rec {
+  name = "decktape";
+  version = "3.14.0";
+
+  src = fetchFromGitHub {
+    owner = "astefanutti";
+    repo = "decktape";
+    rev = "v${version}";
+    hash = "sha256-V7JoYtwP7iQYFi/WhFpkELs7mNKF6CqrMyjWhxLkcTA=";
+  };
+
+  npmDepsHash = "sha256-rahrIhB0GhqvzN2Vu6137Cywr19aQ70gVbNSSYzFD+s=";
+  npmPackFlags = [ "--ignore-scripts" ];
+
+  dontNpmBuild = true;
+
+  env.PUPPETEER_SKIP_DOWNLOAD = 1;
+
+  postFixup = ''
+    wrapProgram $out/bin/decktape \
+      --add-flags "--chrome-path ${chromium}/bin/chromium" \
+      --set PATH ${
+        lib.makeBinPath [
+          chromium
+        ]
+      }
+  '';
+
+  meta = {
+    description = "High-quality PDF exporter for HTML presentation frameworks";
+    mainProgram = "decktape";
+    homepage = "https://github.com/astefanutti/decktape";
+    changelog = "https://github.com/astefanutti/decktape/releases/tag/v${version}";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ fidgetingbits ];
+  };
+}
