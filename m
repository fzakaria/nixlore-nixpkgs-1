From: "Adrian Gunnar Lauterer" <adrian@lauterer.it>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gollama init at 1.27.17
Date: Tue, 12 Nov 2024 19:31:07 +0000
Message-ID: <355493.patch.b91eb750983d@nixpkgs.nixlore.dev>
In-Reply-To: <355493@nixpkgs.nixlore.dev>
References: <355493@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/355493/commits/b91eb750983d5e4f6132f59a377006930ebc7a53
X-GitHub-Login: adrlau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/go/gollama/package.nix | 33 +++++++++++++++++++++++++++++
 1 file changed, 33 insertions(+)
 create mode 100644 pkgs/by-name/go/gollama/package.nix

diff --git a/pkgs/by-name/go/gollama/package.nix b/pkgs/by-name/go/gollama/package.nix
new file mode 100644
index 000000000000..f0be7b325338
--- /dev/null
+++ b/pkgs/by-name/go/gollama/package.nix
@@ -0,0 +1,33 @@
+{
+  lib,
+  buildGoModule,
+  fetchFromGitHub,
+}:
+
+buildGoModule rec {
+  pname = "gollama";
+  version = "1.27.17";
+  src = fetchFromGitHub {
+    owner = "sammcj";
+    repo = "gollama";
+    rev = "v${version}";
+    hash = "sha256-/KemOJwVHdb2BJnV53EVvbuE+0s3WOj4kzcox8hRZ6w="; # Replace with actual hash after first build attempt
+  };
+
+  vendorHash = "sha256-MbadjPW9Oq3lRVa+Qcq4GXaZnBL0n6qLh5I2hJ0XhaY="; # Replace with actual hash after first build attempt
+
+  # Set CI environment variable to skip tests that require Docker
+  doCheck = false;
+  preBuild = ''
+    export CI=1
+  '';
+
+  meta = with lib; {
+    description = "A tool for managing Ollama models";
+    homepage = "https://github.com/sammcj/gollama";
+    license = licenses.mit;
+    maintainers = with maintainers; [ adriangl ];
+    mainProgram = "gollama";
+    platforms = platforms.linux ++ platforms.darwin;
+  };
+}
