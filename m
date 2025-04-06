From: "iamanaws" <78835633+Iamanaws@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] mongodb-cli: init at 2.0.3
Date: Sun, 06 Apr 2025 03:08:15 +0000
Message-ID: <396467.patch.633b315250eb@nixpkgs.nixlore.dev>
In-Reply-To: <396467@nixpkgs.nixlore.dev>
References: <396467@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/396467/commits/633b315250ebee27e146fdfd24f8e834ce5d1b8d
X-GitHub-Login: iamanaws
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/mo/mongodb-cli/package.nix | 41 +++++++++++++++++++++++++
 1 file changed, 41 insertions(+)
 create mode 100644 pkgs/by-name/mo/mongodb-cli/package.nix

diff --git a/pkgs/by-name/mo/mongodb-cli/package.nix b/pkgs/by-name/mo/mongodb-cli/package.nix
new file mode 100644
index 000000000000..8d023508f77d
--- /dev/null
+++ b/pkgs/by-name/mo/mongodb-cli/package.nix
@@ -0,0 +1,41 @@
+{
+  stdenv,
+  fetchFromGitHub,
+  lib,
+  buildGoModule,
+  installShellFiles,
+}:
+
+buildGoModule rec {
+  pname = "mongodb-cli";
+  version = "2.0.3";
+
+  src = fetchFromGitHub {
+    owner = "mongodb";
+    repo = "mongodb-cli";
+    tag = "mongocli/v${version}";
+    sha256 = "sha256-vhx8dxTNngDBy+34e+Er7uqIAGJImJiPmwxZX+EwIG0=";
+  };
+
+  vendorHash = "sha256-825S3jMwgZC3aInuahg6/jg4A9u/bKeie30MB9HexJY=";
+
+  nativeBuildInputs = [ installShellFiles ];
+
+  subPackages = [ "cmd/mongocli" ];
+
+  postInstall = lib.optionalString (stdenv.buildPlatform.canExecute stdenv.hostPlatform) ''
+    installShellCompletion --cmd mongocli \
+      --bash <($out/bin/mongocli completion bash) \
+      --fish <($out/bin/mongocli completion fish) \
+      --zsh <($out/bin/mongocli completion zsh)
+  '';
+
+  meta = {
+    description = "MongoDB CLI enable you to manage your MongoDB via ops manager and cloud manager";
+    homepage = "https://github.com/mongodb/mongodb-cli";
+    changelog = "https://www.mongodb.com/docs/mongocli/current/release-notes/#mongodb-cli-${version}";
+    license = lib.licenses.asl20;
+    maintainers = [ lib.maintainers.iamanaws ];
+    mainProgram = "mongocli";
+  };
+}
