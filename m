From: "Kenichi Kamiya" <kachick1@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/6] lima: prefer version testing in installCheckPhase rather than passthru.tests.version
Date: Tue, 03 Dec 2024 08:46:05 +0000
Message-ID: <361378.patch.f28ecbe89ad9@nixpkgs.nixlore.dev>
In-Reply-To: <361378@nixpkgs.nixlore.dev>
References: <361378@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/361378/commits/f28ecbe89ad9011c0ab45a42a6ed361db2f084e9
X-GitHub-Login: kachick
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/virtualization/lima/default.nix | 14 +++++++++-----
 1 file changed, 9 insertions(+), 5 deletions(-)

diff --git a/pkgs/applications/virtualization/lima/default.nix b/pkgs/applications/virtualization/lima/default.nix
index 8538104effab..74a75ce57871 100644
--- a/pkgs/applications/virtualization/lima/default.nix
+++ b/pkgs/applications/virtualization/lima/default.nix
@@ -7,7 +7,6 @@
   qemu,
   sigtool,
   makeWrapper,
-  testers,
   nix-update-script,
   apple-sdk_15,
   lima,
@@ -72,14 +71,19 @@ buildGoModule rec {
     '';
 
   doInstallCheck = true;
+  # Workaround for: "panic: $HOME is not defined" at https://github.com/lima-vm/lima/blob/v1.0.2/pkg/limayaml/defaults.go#L52
+  # Don't use versionCheckHook for this package. It cannot inject environment variables.
   installCheckPhase = ''
+    if [[ "$(HOME="$(mktemp -d)" "$out/bin/limactl" --version | cut -d ' ' -f 3)" == "${version}" ]]; then
+      echo '${pname} smoke check passed'
+    else
+      echo '${pname} smoke check failed'
+      return 1
+    fi
     USER=nix $out/bin/limactl validate templates/default.yaml
   '';
 
-  passthru = {
-    tests.version = testers.testVersion { package = lima; };
-    updateScript = nix-update-script { };
-  };
+  passthru.updateScript = nix-update-script { };
 
   meta = with lib; {
     homepage = "https://github.com/lima-vm/lima";
