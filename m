From: "Doron Behar" <doron.behar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] gopass-jsonapi: move to pkgs/by-name
Date: Sun, 24 Nov 2024 16:36:53 +0000
Message-ID: <358760.patch.2fa59ab86bb5@nixpkgs.nixlore.dev>
In-Reply-To: <358760@nixpkgs.nixlore.dev>
References: <358760@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/358760/commits/2fa59ab86bb5d4bb98631df1d00c46714f7b8e61
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/go/gopass-jsonapi/package.nix | 53 ++++++++++++++++++++++
 pkgs/tools/security/gopass/jsonapi.nix     | 53 ----------------------
 pkgs/top-level/all-packages.nix            |  2 -
 3 files changed, 53 insertions(+), 55 deletions(-)
 create mode 100644 pkgs/by-name/go/gopass-jsonapi/package.nix
 delete mode 100644 pkgs/tools/security/gopass/jsonapi.nix

diff --git a/pkgs/by-name/go/gopass-jsonapi/package.nix b/pkgs/by-name/go/gopass-jsonapi/package.nix
new file mode 100644
index 000000000000..3b1373f1d565
--- /dev/null
+++ b/pkgs/by-name/go/gopass-jsonapi/package.nix
@@ -0,0 +1,53 @@
+{
+  lib,
+  makeWrapper,
+  buildGoModule,
+  fetchFromGitHub,
+  installShellFiles,
+  gopass,
+}:
+
+buildGoModule rec {
+  pname = "gopass-jsonapi";
+  version = "1.15.14";
+
+  src = fetchFromGitHub {
+    owner = "gopasspw";
+    repo = "gopass-jsonapi";
+    rev = "v${version}";
+    hash = "sha256-DbfmjgIUqgWVYyPqkcaeE5JKzqElNbrGnx62Fd8v7Hg=";
+  };
+
+  vendorHash = "sha256-Aahu0afi6bPnvz/NSZznbp0y9vMJWDj1Bq7tWGRmm7g=";
+
+  subPackages = [ "." ];
+
+  nativeBuildInputs = [
+    installShellFiles
+    makeWrapper
+  ];
+
+  ldflags = [
+    "-s"
+    "-w"
+    "-X main.version=${version}"
+    "-X main.commit=${src.rev}"
+  ];
+
+  postFixup = ''
+    wrapProgram $out/bin/gopass-jsonapi \
+      --prefix PATH : "${gopass.wrapperPath}"
+  '';
+
+  meta = {
+    description = "Enables communication with gopass via JSON messages";
+    homepage = "https://github.com/gopasspw/gopass-jsonapi";
+    changelog = "https://github.com/gopasspw/gopass-jsonapi/blob/v${version}/CHANGELOG.md";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [
+      maxhbr
+      doronbehar
+    ];
+    mainProgram = "gopass-jsonapi";
+  };
+}
diff --git a/pkgs/tools/security/gopass/jsonapi.nix b/pkgs/tools/security/gopass/jsonapi.nix
deleted file mode 100644
index 3b1373f1d565..000000000000
--- a/pkgs/tools/security/gopass/jsonapi.nix
+++ /dev/null
@@ -1,53 +0,0 @@
-{
-  lib,
-  makeWrapper,
-  buildGoModule,
-  fetchFromGitHub,
-  installShellFiles,
-  gopass,
-}:
-
-buildGoModule rec {
-  pname = "gopass-jsonapi";
-  version = "1.15.14";
-
-  src = fetchFromGitHub {
-    owner = "gopasspw";
-    repo = "gopass-jsonapi";
-    rev = "v${version}";
-    hash = "sha256-DbfmjgIUqgWVYyPqkcaeE5JKzqElNbrGnx62Fd8v7Hg=";
-  };
-
-  vendorHash = "sha256-Aahu0afi6bPnvz/NSZznbp0y9vMJWDj1Bq7tWGRmm7g=";
-
-  subPackages = [ "." ];
-
-  nativeBuildInputs = [
-    installShellFiles
-    makeWrapper
-  ];
-
-  ldflags = [
-    "-s"
-    "-w"
-    "-X main.version=${version}"
-    "-X main.commit=${src.rev}"
-  ];
-
-  postFixup = ''
-    wrapProgram $out/bin/gopass-jsonapi \
-      --prefix PATH : "${gopass.wrapperPath}"
-  '';
-
-  meta = {
-    description = "Enables communication with gopass via JSON messages";
-    homepage = "https://github.com/gopasspw/gopass-jsonapi";
-    changelog = "https://github.com/gopasspw/gopass-jsonapi/blob/v${version}/CHANGELOG.md";
-    license = lib.licenses.mit;
-    maintainers = with lib.maintainers; [
-      maxhbr
-      doronbehar
-    ];
-    mainProgram = "gopass-jsonapi";
-  };
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 98a076259d50..307b5d0330de 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -1907,8 +1907,6 @@ with pkgs;
 
   gopass-hibp = callPackage ../tools/security/gopass/hibp.nix { };
 
-  gopass-jsonapi = callPackage ../tools/security/gopass/jsonapi.nix { };
-
   git-credential-gopass = callPackage ../tools/security/gopass/git-credential.nix { };
 
   gopass-summon-provider = callPackage ../tools/security/gopass/summon.nix { };
