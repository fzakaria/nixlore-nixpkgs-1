From: "Nikolay Korotkiy" <sikmir@disroot.org>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?[PATCH_1/2]_qrcp:_0.11.2_=E2=86=92_0.11.3,_fix_cross_compilatio?= =?utf-8?q?n?=
Date: Tue, 03 Sep 2024 18:57:12 +0000
Message-ID: <339319.patch.418baf49783e@nixpkgs.nixlore.dev>
In-Reply-To: <339319@nixpkgs.nixlore.dev>
References: <339319@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/339319/commits/418baf49783ea414650de33fac31a96b1e1354c1
X-GitHub-Login: sikmir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/networking/qrcp/default.nix | 17 ++++++++++-------
 1 file changed, 10 insertions(+), 7 deletions(-)

diff --git a/pkgs/tools/networking/qrcp/default.nix b/pkgs/tools/networking/qrcp/default.nix
index c9b463d25298..748412e17cba 100644
--- a/pkgs/tools/networking/qrcp/default.nix
+++ b/pkgs/tools/networking/qrcp/default.nix
@@ -1,4 +1,5 @@
 { lib
+, stdenv
 , buildGoModule
 , fetchFromGitHub
 , installShellFiles
@@ -6,32 +7,34 @@
 
 buildGoModule rec {
   pname = "qrcp";
-  version = "0.11.2";
+  version = "0.11.3";
 
   src = fetchFromGitHub {
     owner = "claudiodangelis";
     repo = "qrcp";
     rev = version;
-    hash = "sha256-BuZn+7gTjsHTUDu33JXTrntb5LUzcq3ZsmgFg+6ivZg=";
+    hash = "sha256-MmWBcDtZUDX5IV7XXifBp7KfeRh+0qU4vdfCoMv/UNk=";
   };
 
   vendorHash = "sha256-lqGPPyoSO12MyeYIuYcqDVHukj7oR3zmHgsS6SxY3yo=";
 
   subPackages = [ "." ];
 
+  ldflags = [ "-s" "-w" "-X github.com/claudiodangelis/qrcp/version.version=${version}" ];
+
   nativeBuildInputs = [
     installShellFiles
   ];
 
-  postInstall = ''
+  postInstall = lib.optionalString (stdenv.buildPlatform.canExecute stdenv.hostPlatform) ''
     installShellCompletion --cmd qrcp \
       --bash <($out/bin/qrcp completion bash) \
       --fish <($out/bin/qrcp completion fish) \
       --zsh <($out/bin/qrcp completion zsh)
   '';
 
-  meta = with lib; {
-    homepage = "https://claudiodangelis.com/qrcp/";
+  meta = {
+    homepage = "https://qrcp.sh/";
     description = "Transfer files over wifi by scanning a QR code from your terminal";
     longDescription = ''
       qrcp binds a web server to the address of your Wi-Fi network
@@ -39,8 +42,8 @@ buildGoModule rec {
       handler serves the content and exits the program when the transfer is
       complete.
     '';
-    license = licenses.mit;
-    maintainers = with maintainers; [ fgaz ];
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ fgaz ];
     mainProgram = "qrcp";
   };
 }
