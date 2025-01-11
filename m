From: "Darragh Elliott" <me@delliott.xyz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] gokapi: init at 1.9.6
Date: Sat, 11 Jan 2025 12:02:19 +0000
Message-ID: <372911.patch.9fe236c0ec54@nixpkgs.nixlore.dev>
In-Reply-To: <372911@nixpkgs.nixlore.dev>
References: <372911@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/372911/commits/9fe236c0ec547a0539601aacd38c306d23939edc
X-GitHub-Login: delliottxyz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/go/gokapi/package.nix | 72 ++++++++++++++++++++++++++++++
 1 file changed, 72 insertions(+)
 create mode 100644 pkgs/by-name/go/gokapi/package.nix

diff --git a/pkgs/by-name/go/gokapi/package.nix b/pkgs/by-name/go/gokapi/package.nix
new file mode 100644
index 000000000000..05e904344edb
--- /dev/null
+++ b/pkgs/by-name/go/gokapi/package.nix
@@ -0,0 +1,72 @@
+{
+  lib,
+  buildGoModule,
+  fetchFromGitHub,
+  nixosTests,
+  nix-update-script,
+  versionCheckHook,
+}:
+
+buildGoModule rec {
+  pname = "gokapi";
+  version = "1.9.6";
+
+  src = fetchFromGitHub {
+    owner = "Forceu";
+    repo = "Gokapi";
+    tag = "v${version}";
+    hash = "sha256-RDEvKh3tUun7wt1nhtCim95wEN9V9RlztZ9zcw9nS1o=";
+  };
+
+  vendorHash = "sha256-9GRAlgng+yq7q0VQz374jIOCjeDIIDD631BglM/FsQQ=";
+
+  preBuild = ''
+    # This is the go generate is ran in the upstream builder, but we have to run the components seperately for things to work.
+    # go generate ./...
+    # Hopefully at some point this is no longer necessary
+
+    # Enter package dir, to match behaviour of go:generate
+    cd ./cmd/gokapi/
+    go run "../../build/go-generate/updateVersionNumbers.go"
+    # Ran by go-generate, but breaks build in nix
+    # As it tries to download "golang.org/x/exp/slices"
+    # go run "../../build/go-generate/updateProtectedUrls.go"
+    go run "../../build/go-generate/buildWasm.go"
+    # Must specify go root to import wasm_exec.js
+    GOROOT="$(go env GOROOT)" go run "../../build/go-generate/copyStaticFiles.go"
+    # Return to toplevel before build
+    cd ../..
+  '';
+
+  subPackages = [
+    "cmd/gokapi"
+  ];
+
+  ldflags = [
+    "-s"
+    "-w"
+  ];
+
+  nativeInstallCheckInputs = [ versionCheckHook ];
+  versionCheckProgramArg = "--version";
+  doInstallCheck = true;
+
+  passthru = {
+    tests = {
+      inherit (nixosTests) gokapi;
+    };
+    updateScript = nix-update-script { };
+  };
+
+  meta = {
+    description = "Lightweight selfhosted Firefox Send alternative without public upload. AWS S3 supported";
+    homepage = "https://github.com/Forceu/Gokapi";
+    changelog = "https://github.com/Forceu/Gokapi/releases/tag/v${version}";
+    license = lib.licenses.agpl3Only;
+    platforms = lib.platforms.linux;
+    maintainers = with lib.maintainers; [
+      delliott
+    ];
+    mainProgram = "gokapi";
+  };
+}
