From: "Adam Stephens" <adam@valkor.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] incus: statically compile client and expose output
Date: Wed, 29 Nov 2023 13:56:45 +0000
Message-ID: <270943.patch.04b50cdd39fd@nixpkgs.nixlore.dev>
In-Reply-To: <270943@nixpkgs.nixlore.dev>
References: <270943@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/270943/commits/04b50cdd39fdd4abc6524992696a1a736733600c
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/in/incus-unwrapped/package.nix | 18 +++++++++++++---
 pkgs/by-name/in/incus/package.nix           | 24 +++++++++++++++++----
 2 files changed, 35 insertions(+), 7 deletions(-)

diff --git a/pkgs/by-name/in/incus-unwrapped/package.nix b/pkgs/by-name/in/incus-unwrapped/package.nix
index 925a485a0723..baa57b254682 100644
--- a/pkgs/by-name/in/incus-unwrapped/package.nix
+++ b/pkgs/by-name/in/incus-unwrapped/package.nix
@@ -1,4 +1,5 @@
 { lib
+, stdenv
 , buildGoModule
 , fetchFromGitHub
 , fetchpatch
@@ -19,6 +20,8 @@ buildGoModule rec {
   pname = "incus-unwrapped";
   version = "0.4.0";
 
+  outputs = [ "out" "client" ];
+
   src = fetchFromGitHub {
     owner = "lxc";
     repo = "incus";
@@ -41,11 +44,14 @@ buildGoModule rec {
       --replace "/usr/share/misc/usb.ids" "${hwdata}/share/hwdata/usb.ids"
   '';
 
-  excludedPackages = [
+  excludedPackages = if stdenv.isLinux then [
     "cmd/incus-agent"
     "cmd/incus-migrate"
     "cmd/lxd-to-incus"
     "test/mini-oidc"
+  ] else [
+    # non-linux only supports the client, installed in postBuild
+    ".*"
   ];
 
   nativeBuildInputs = [
@@ -53,7 +59,7 @@ buildGoModule rec {
     pkg-config
   ];
 
-  buildInputs = [
+  buildInputs = lib.optionals stdenv.isLinux [
     lxc
     acl
     libcap
@@ -69,7 +75,9 @@ buildGoModule rec {
   CGO_LDFLAGS_ALLOW = "(-Wl,-wrap,pthread_create)|(-Wl,-z,now)";
 
   postBuild = ''
-    make incus-agent incus-migrate
+    ${lib.optionalString stdenv.isLinux "make incus-agent incus-migrate"}
+
+    CGO_ENABLED=0 go install ./cmd/incus
   '';
 
   preCheck =
@@ -92,6 +100,10 @@ buildGoModule rec {
     installShellCompletion --cmd incus \
       --fish <($out/bin/incus completion fish) \
       --zsh <($out/bin/incus completion zsh)
+
+    mkdir -p $client/bin
+    mv $out/bin/incus $client/bin/
+    mv $out/share $client/
   '';
 
 
diff --git a/pkgs/by-name/in/incus/package.nix b/pkgs/by-name/in/incus/package.nix
index e02876407a7b..9fde8824f24d 100644
--- a/pkgs/by-name/in/incus/package.nix
+++ b/pkgs/by-name/in/incus/package.nix
@@ -95,23 +95,39 @@ let
     { name = "OVMF_VARS.fd"; path = "${ovmf-2mb.fd}/FV/${ovmf-prefix}_VARS.fd"; }
     { name = "OVMF_VARS.ms.fd"; path = "${ovmf-2mb.fd}/FV/${ovmf-prefix}_VARS.fd"; }
   ];
+
+  client = symlinkJoin {
+    name = "incus-client-${incus-unwrapped.version}";
+
+    paths = [ incus-unwrapped.client ];
+
+    nativeBuildInputs = [ makeWrapper ];
+
+    postBuild = ''
+      wrapProgram $out/bin/incus --prefix PATH : ${lib.makeBinPath clientBinPath}
+    '';
+
+    inherit (incus-unwrapped) meta version;
+    pname = "incus-client";
+  };
 in
 symlinkJoin {
   name = "incus-${incus-unwrapped.version}";
 
-  paths = [ incus-unwrapped ];
+  paths = [ incus-unwrapped client  ];
 
   nativeBuildInputs = [ makeWrapper ];
 
   postBuild = ''
     wrapProgram $out/bin/incusd --prefix PATH : ${lib.escapeShellArg binPath}:${qemu_kvm}/libexec:$out/bin --set INCUS_OVMF_PATH ${ovmf}
-
-    wrapProgram $out/bin/incus --prefix PATH : ${lib.makeBinPath clientBinPath}
   '';
 
   passthru = {
     inherit (incus-unwrapped) tests;
   };
 
-  inherit (incus-unwrapped) meta pname version;
+  inherit (incus-unwrapped) pname version;
+  meta = incus-unwrapped.meta // { platforms = lib.platforms.linux; };
+
+  inherit client;
 }
