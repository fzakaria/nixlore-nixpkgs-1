From: "Sebastian Kowalak" <skowalak@phoenixcontact-sb.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] gqlgen: init at 0.17.63
Date: Wed, 15 Jan 2025 18:41:56 +0000
Message-ID: <374121.patch.b07c183bf073@nixpkgs.nixlore.dev>
In-Reply-To: <374121@nixpkgs.nixlore.dev>
References: <374121@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/374121/commits/b07c183bf073428060ad6f6abe4f588afc6e3ea0
X-GitHub-Login: skowalak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gq/gqlgen/package.nix | 47 ++++++++++++++++++++++++++++++
 1 file changed, 47 insertions(+)
 create mode 100644 pkgs/by-name/gq/gqlgen/package.nix

diff --git a/pkgs/by-name/gq/gqlgen/package.nix b/pkgs/by-name/gq/gqlgen/package.nix
new file mode 100644
index 000000000000..35606048bccd
--- /dev/null
+++ b/pkgs/by-name/gq/gqlgen/package.nix
@@ -0,0 +1,47 @@
+{
+  lib,
+  fetchFromGitHub,
+  buildGoModule,
+  versionCheckHook,
+}:
+
+let
+  version = "0.17.63";
+in
+buildGoModule {
+  pname = "gqlgen";
+  inherit version;
+
+  src = fetchFromGitHub {
+    owner = "99designs";
+    repo = "gqlgen";
+    tag = "v${version}";
+    hash = "sha256-J9+pleHdbQMHP/Aq9Pl6ise6PDvRqxQ72Iq7SNxgMws=";
+  };
+
+  vendorHash = "sha256-hPUWYOfCx+kW2dJsjkCE/7bwofnGdQbDTvfZ877/pCk=";
+
+  subPackages = [ "." ];
+
+  env.CGO_ENABLED = 0;
+
+  checkFlags = [
+    "-skip=^TestGenerate$" # skip tests that want to run `go mod tidy`
+  ];
+
+  nativeInstallCheckInputs = [
+    versionCheckHook
+  ];
+  doInstallCheck = true;
+
+  versionCheckProgramArg = "version";
+
+  meta = {
+    homepage = "https://github.com/99designs/gqlgen";
+    changelog = "https://github.com/99designs/gqlgen/releases/tag/v${version}";
+    description = "go generate based graphql server library";
+    license = lib.licenses.mit;
+    mainProgram = "gqlgen";
+    maintainers = with lib.maintainers; [ skowalak ];
+  };
+}
