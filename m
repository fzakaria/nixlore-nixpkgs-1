From: "commiterate" <111539270+commiterate@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] fake-gcs-server: init at 1.52.2
Date: Fri, 28 Feb 2025 07:27:25 +0000
Message-ID: <385745.patch.de26325e054f@nixpkgs.nixlore.dev>
In-Reply-To: <385745@nixpkgs.nixlore.dev>
References: <385745@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/385745/commits/de26325e054f71bb68ae88d681736f200cb95da2
X-GitHub-Login: commiterate
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fa/fake-gcs-server/package.nix | 32 +++++++++++++++++++++
 1 file changed, 32 insertions(+)
 create mode 100644 pkgs/by-name/fa/fake-gcs-server/package.nix

diff --git a/pkgs/by-name/fa/fake-gcs-server/package.nix b/pkgs/by-name/fa/fake-gcs-server/package.nix
new file mode 100644
index 000000000000..62f9401562a7
--- /dev/null
+++ b/pkgs/by-name/fa/fake-gcs-server/package.nix
@@ -0,0 +1,32 @@
+{
+  lib,
+  buildGoModule,
+  fetchFromGitHub,
+  nix-update-script,
+}:
+
+buildGoModule rec {
+  pname = "fake-gcs-server";
+  version = "1.52.2";
+
+  src = fetchFromGitHub {
+    owner = "fsouza";
+    repo = "fake-gcs-server";
+    tag = "v${version}";
+    hash = "sha256-sidMCbJAK3bRGJyyFIUn7e5y0z4O72JWCICHf4JL4yo=";
+  };
+
+  vendorHash = "sha256-oTJ4DCsDazo58ozsAKI0BG7rxfF8oeiIl6vQpRng+LM=";
+
+  passthru = {
+    updateScript = nix-update-script { };
+  };
+
+  meta = {
+    description = "Google Cloud Storage emulator & testing library";
+    homepage = "https://github.com/fsouza/fake-gcs-server";
+    license = lib.licenses.bsd2;
+    mainProgram = "fake-gcs-server";
+    maintainers = with lib.maintainers; [ jpetrucciani ];
+  };
+}
