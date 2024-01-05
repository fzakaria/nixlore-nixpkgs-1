From: "06kellyjac" <dev@j-k.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pgroll: init at 0.4.4
Date: Fri, 05 Jan 2024 19:19:10 +0000
Message-ID: <278990.patch.234a243d3ed8@nixpkgs.nixlore.dev>
In-Reply-To: <278990@nixpkgs.nixlore.dev>
References: <278990@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/278990/commits/234a243d3ed84110c0498dfd298a21744a6d673d
X-GitHub-Login: 06kellyjac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pg/pgroll/package.nix | 64 ++++++++++++++++++++++++++++++
 1 file changed, 64 insertions(+)
 create mode 100644 pkgs/by-name/pg/pgroll/package.nix

diff --git a/pkgs/by-name/pg/pgroll/package.nix b/pkgs/by-name/pg/pgroll/package.nix
new file mode 100644
index 000000000000..801ce0182ecf
--- /dev/null
+++ b/pkgs/by-name/pg/pgroll/package.nix
@@ -0,0 +1,64 @@
+{ lib
+, buildGoModule
+, fetchFromGitHub
+  # for completions
+, stdenv
+, installShellFiles
+, buildPackages
+}:
+
+buildGoModule rec {
+  pname = "pgroll";
+  version = "0.4.4";
+
+  src = fetchFromGitHub {
+    owner = "xataio";
+    repo = "pgroll";
+    rev = "v${version}";
+    hash = "sha256-v9XtOzKZVIn2aLRUKP/Lpm3UkweHIapUdZt384OX7lc=";
+  };
+
+  vendorHash = "sha256-eNSTDpSkxJcctYfJ3Mnwi8THdZx6ysfzxk/qVnXR0PA=";
+
+  ldflags = [
+    "-s"
+    "-w"
+    "-X=github.com/xataio/pgroll/cmd.Version=${version}"
+  ];
+
+  nativeBuildInputs = [ installShellFiles ];
+
+  # tests use docker
+  doCheck = false;
+
+  postInstall =
+    let
+      execSelf = if stdenv.buildPlatform.canExecute stdenv.hostPlatform then placeholder "out" else buildPackages.pgroll;
+      cmd = meta.mainProgram;
+    in
+    ''
+      installShellCompletion --cmd ${cmd} \
+        --bash <(${execSelf}/bin/${cmd} completion bash) \
+        --fish <(${execSelf}/bin/${cmd} completion fish) \
+        --zsh <(${execSelf}/bin/${cmd} completion zsh)
+    '';
+
+  meta = with lib; {
+    description = "PostgreSQL zero-downtime migrations made easy";
+    longDescription = ''
+      pgroll is an open source command-line tool that offers safe and reversible
+      schema migrations for PostgreSQL by serving multiple schema versions
+      simultaneously. It takes care of the complex migration operations to
+      ensure that client applications continue working while the database schema
+      is being updated. This includes ensuring changes are applied without
+      locking the database, and that both old and new schema versions work
+      simultaneously (even when breaking changes are being made!). This removes
+      risks related to schema migrations, and greatly simplifies client
+      application rollout, also allowing for instant rollbacks.
+    '';
+    homepage = "https://github.com/xataio/pgroll";
+    license = licenses.asl20;
+    maintainers = with maintainers; [ jk prit342 ];
+    mainProgram = "pgroll";
+  };
+}
