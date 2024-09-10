From: "Louis Thevenet" <louis.tvnt@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] see-cat: init at 0.8.1
Date: Tue, 10 Sep 2024 07:03:07 +0000
Message-ID: <340941.patch.a1ba031cd54b@nixpkgs.nixlore.dev>
In-Reply-To: <340941@nixpkgs.nixlore.dev>
References: <340941@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/340941/commits/a1ba031cd54bca31de3448742e7bca042889c019
X-GitHub-Login: louis-thevenet
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/se/see-cat/package.nix | 38 +++++++++++++++++++++++++++++
 1 file changed, 38 insertions(+)
 create mode 100644 pkgs/by-name/se/see-cat/package.nix

diff --git a/pkgs/by-name/se/see-cat/package.nix b/pkgs/by-name/se/see-cat/package.nix
new file mode 100644
index 000000000000..c8c213272a52
--- /dev/null
+++ b/pkgs/by-name/se/see-cat/package.nix
@@ -0,0 +1,38 @@
+{
+  lib,
+  fetchFromGitHub,
+  rustPlatform,
+  pkg-config,
+}:
+rustPlatform.buildRustPackage rec {
+  pname = "see-cat";
+  version = "0.8.1";
+
+  src = fetchFromGitHub {
+    owner = "guilhermeprokisch";
+    repo = "see";
+    rev = "v${version}";
+    hash = "sha256-VCUrPCaG2fKp9vpFLzNLcfCBu2NiwdY2+bo1pd7anZY=";
+  };
+
+  cargoHash = "sha256-lfpJ40QpZ9eQhDFJjLwiDU5DmaYAqCh5iJSjZ+jj+kk=";
+
+  nativeBuildInputs = [
+    pkg-config
+  ];
+
+  meta = {
+    description = "Cute cat(1) for the terminal";
+    longDescription = ''
+      see is a powerful file visualization tool for the terminal, offering
+      advanced code viewing capabilities, Markdown rendering, and
+      more. It provides syntax highlighting, emoji support, and image
+      rendering capabilities, offering a visually appealing way to view
+      various file types directly in your console.
+    '';
+    homepage = "https://github.com/guilhermeprokisch/see";
+    license = lib.licenses.mit;
+    mainProgram = "see";
+    maintainers = with lib.maintainers; [ louis-thevenet ];
+  };
+}
