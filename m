From: "Aaron Jheng" <wentworth@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cue: move to by-name
Date: Sun, 21 Jan 2024 01:25:39 +0000
Message-ID: <282457.patch.b0c02928501e@nixpkgs.nixlore.dev>
In-Reply-To: <282457@nixpkgs.nixlore.dev>
References: <282457@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/282457/commits/b0c02928501e9620da1c6abd25ca7b3ec6df73e2
X-GitHub-Login: aaronjheng
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/cu/cue/package.nix        | 52 ++++++++++++++++++++++++++
 pkgs/development/tools/cue/default.nix | 52 --------------------------
 pkgs/top-level/all-packages.nix        |  2 -
 3 files changed, 52 insertions(+), 54 deletions(-)
 create mode 100644 pkgs/by-name/cu/cue/package.nix
 delete mode 100644 pkgs/development/tools/cue/default.nix

diff --git a/pkgs/by-name/cu/cue/package.nix b/pkgs/by-name/cu/cue/package.nix
new file mode 100644
index 000000000000..1afee9cd7551
--- /dev/null
+++ b/pkgs/by-name/cu/cue/package.nix
@@ -0,0 +1,52 @@
+{ buildGoModule
+, fetchFromGitHub
+, lib
+, installShellFiles
+, testers
+, cue
+}:
+
+buildGoModule rec {
+  pname = "cue";
+  version = "0.7.0";
+
+  src = fetchFromGitHub {
+    owner = "cue-lang";
+    repo = "cue";
+    rev = "v${version}";
+    hash = "sha256-L2KEOnUmQ6K+VtyJEha0LBWPVt+FqNh94gi3cMg82x0=";
+  };
+
+  vendorHash = "sha256-Eq51sydt2eu3pSCRjepvxpU01T0vr0axx9XEk34db28=";
+
+  subPackages = [ "cmd/cue" ];
+
+  nativeBuildInputs = [ installShellFiles ];
+
+  ldflags = [ "-s" "-w" "-X cuelang.org/go/cmd/cue/cmd.version=${version}" ];
+
+  postInstall = ''
+    # Completions
+    installShellCompletion --cmd cue \
+      --bash <($out/bin/cue completion bash) \
+      --fish <($out/bin/cue completion fish) \
+      --zsh <($out/bin/cue completion zsh)
+  '';
+
+  doInstallCheck = true;
+  installCheckPhase = ''
+    $out/bin/cue eval - <<<'a: "all good"' > /dev/null
+  '';
+
+  passthru.tests.version = testers.testVersion {
+    package = cue;
+    command = "cue version";
+  };
+
+  meta = with lib;  {
+    description = "A data constraint language which aims to simplify tasks involving defining and using data";
+    homepage = "https://cuelang.org/";
+    license = lib.licenses.asl20;
+    maintainers = with maintainers; [ aaronjheng ];
+  };
+}
diff --git a/pkgs/development/tools/cue/default.nix b/pkgs/development/tools/cue/default.nix
deleted file mode 100644
index 1afee9cd7551..000000000000
--- a/pkgs/development/tools/cue/default.nix
+++ /dev/null
@@ -1,52 +0,0 @@
-{ buildGoModule
-, fetchFromGitHub
-, lib
-, installShellFiles
-, testers
-, cue
-}:
-
-buildGoModule rec {
-  pname = "cue";
-  version = "0.7.0";
-
-  src = fetchFromGitHub {
-    owner = "cue-lang";
-    repo = "cue";
-    rev = "v${version}";
-    hash = "sha256-L2KEOnUmQ6K+VtyJEha0LBWPVt+FqNh94gi3cMg82x0=";
-  };
-
-  vendorHash = "sha256-Eq51sydt2eu3pSCRjepvxpU01T0vr0axx9XEk34db28=";
-
-  subPackages = [ "cmd/cue" ];
-
-  nativeBuildInputs = [ installShellFiles ];
-
-  ldflags = [ "-s" "-w" "-X cuelang.org/go/cmd/cue/cmd.version=${version}" ];
-
-  postInstall = ''
-    # Completions
-    installShellCompletion --cmd cue \
-      --bash <($out/bin/cue completion bash) \
-      --fish <($out/bin/cue completion fish) \
-      --zsh <($out/bin/cue completion zsh)
-  '';
-
-  doInstallCheck = true;
-  installCheckPhase = ''
-    $out/bin/cue eval - <<<'a: "all good"' > /dev/null
-  '';
-
-  passthru.tests.version = testers.testVersion {
-    package = cue;
-    command = "cue version";
-  };
-
-  meta = with lib;  {
-    description = "A data constraint language which aims to simplify tasks involving defining and using data";
-    homepage = "https://cuelang.org/";
-    license = lib.licenses.asl20;
-    maintainers = with maintainers; [ aaronjheng ];
-  };
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 663b0dd61601..4d02013dfafd 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -3728,8 +3728,6 @@ with pkgs;
 
   cudd = callPackage ../development/libraries/cudd { };
 
-  cue = callPackage ../development/tools/cue { };
-
   writeCueValidator = callPackage ../development/tools/cue/validator.nix { };
 
   cuelsp = callPackage ../development/tools/cuelsp { };
