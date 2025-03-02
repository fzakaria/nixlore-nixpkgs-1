From: =?utf-8?q?T=C3=A9rence_Chateign=C3=A9?= <terence.chateigne@posteo.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gowebly: init at 3.0.2
Date: Sun, 02 Mar 2025 16:51:56 +0000
Message-ID: <386425.patch.c54d973e48f2@nixpkgs.nixlore.dev>
In-Reply-To: <386425@nixpkgs.nixlore.dev>
References: <386425@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/386425/commits/c54d973e48f2c6cd6e1dbe924db15857500de31a
X-GitHub-Login: cterence
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/go/gowebly/package.nix | 48 +++++++++++++++++++++++++++++
 1 file changed, 48 insertions(+)
 create mode 100644 pkgs/by-name/go/gowebly/package.nix

diff --git a/pkgs/by-name/go/gowebly/package.nix b/pkgs/by-name/go/gowebly/package.nix
new file mode 100644
index 000000000000..0af5a04ef766
--- /dev/null
+++ b/pkgs/by-name/go/gowebly/package.nix
@@ -0,0 +1,48 @@
+{
+  lib,
+  buildGo124Module,
+  fetchFromGitHub,
+  versionCheckHook,
+  nix-update-script,
+}:
+
+buildGo124Module rec {
+  pname = "gowebly";
+  version = "3.0.2";
+
+  src = fetchFromGitHub {
+    owner = "gowebly";
+    repo = "gowebly";
+    tag = "v${version}";
+    hash = "sha256-QsU5Brzs3FeFkQPmpXwehP1G6MocHtCZ9uhw1lFtOEU=";
+  };
+
+  vendorHash = "sha256-wOpenKh+4v0gRY0Zvx3URi4D1jXSrIONcrlzyjJUaSg=";
+
+  env.CGO_ENABLED = 0;
+
+  ldflags = [
+    "-s"
+    "-w"
+  ];
+
+  nativeInstallCheckInputs = [ versionCheckHook ];
+  versionCheckProgramArg = "doctor";
+  doInstallCheck = true;
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "CLI tool to create web applications with Go backend";
+    longDescription = ''
+      A CLI tool that makes it easy to create web applications
+      with Go on the backend, using htmx, hyperscript or Alpine.js,
+      and the most popular CSS frameworks on the frontend.
+    '';
+    homepage = "https://gowebly.org";
+    changelog = "https://github.com/gowebly/gowebly/releases/tag/v${version}";
+    license = lib.licenses.asl20;
+    mainProgram = "gowebly";
+    maintainers = with lib.maintainers; [ cterence ];
+  };
+}
