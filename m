From: "nat" <nat@nekopon.pl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] defuddle-cli: init at 0.6.4
Date: Fri, 23 May 2025 17:16:48 +0000
Message-ID: <410237.patch.be3ef9cbba2b@nixpkgs.nixlore.dev>
In-Reply-To: <410237@nixpkgs.nixlore.dev>
References: <410237@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/410237/commits/be3ef9cbba2bbb8e018088817ed80d9440540a30
X-GitHub-Login: surfaceflinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/de/defuddle-cli/package.nix | 30 ++++++++++++++++++++++++
 1 file changed, 30 insertions(+)
 create mode 100644 pkgs/by-name/de/defuddle-cli/package.nix

diff --git a/pkgs/by-name/de/defuddle-cli/package.nix b/pkgs/by-name/de/defuddle-cli/package.nix
new file mode 100644
index 000000000000..871042e46e55
--- /dev/null
+++ b/pkgs/by-name/de/defuddle-cli/package.nix
@@ -0,0 +1,30 @@
+{
+  buildNpmPackage,
+  fetchFromGitHub,
+  gitUpdater,
+  lib,
+}:
+
+buildNpmPackage rec {
+  pname = "defuddle-cli";
+  version = "0.6.4";
+
+  src = fetchFromGitHub {
+    owner = "kepano";
+    repo = "defuddle-cli";
+    tag = "${version}";
+    hash = "sha256-28XmpFKzBKNhRkPOGaacJVw8hjQUZq2nwuR0vNo8aW0=";
+  };
+
+  npmDepsHash = "sha256-rRo+ty/E09OS+cWDnKQkROEdDc0hiB5g1h/+NbJe+/M=";
+
+  passthru.updateScript = gitUpdater { };
+
+  meta = {
+    description = "Command line utility to extract clean html, markdown and metadata from web pages";
+    homepage = "https://github.com/kepano/defuddle-cli";
+    license = lib.licenses.mit;
+    mainProgram = "defuddle";
+    maintainers = with lib.maintainers; [ surfaceflinger ];
+  };
+}
