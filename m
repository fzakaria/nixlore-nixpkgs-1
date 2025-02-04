From: "Ivan Trubach" <mr.trubach@icloud.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] pulumiPackages.pulumi-yandex-unofficial: 0.98.0 -> 0.99.1
Date: Tue, 04 Feb 2025 15:15:36 +0000
Message-ID: <379358.patch.e8948806e828@nixpkgs.nixlore.dev>
In-Reply-To: <379358@nixpkgs.nixlore.dev>
References: <379358@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/379358/commits/e8948806e828895f539420dba1b88cebdb9ad220
X-GitHub-Login: tie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../admin/pulumi-packages/pulumi-yandex-unofficial.nix | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/pkgs/tools/admin/pulumi-packages/pulumi-yandex-unofficial.nix b/pkgs/tools/admin/pulumi-packages/pulumi-yandex-unofficial.nix
index f74d82ec1268..a2539b8ef3d0 100644
--- a/pkgs/tools/admin/pulumi-packages/pulumi-yandex-unofficial.nix
+++ b/pkgs/tools/admin/pulumi-packages/pulumi-yandex-unofficial.nix
@@ -7,19 +7,20 @@
 mkPulumiPackage rec {
   owner = "Regrau";
   repo = "pulumi-yandex";
-  version = "0.98.0";
+  version = "0.99.1";
   rev = "v${version}";
-  hash = "sha256-Olwl4JNrJUiJaGha7ZT0Qb0+6hRKxOOy06eKMJfYf0I=";
-  vendorHash = "sha256-8mu0msSq59f5GZNo7YIGuNTYealGyEL9kwk0jCcSO68=";
+  hash = "sha256-LCWrt5TIvzXssLjV523K27LWzd+za88WLzgbLLnK+sw=";
+  vendorHash = "sha256-z9UAGX3PRInlO8v/1zgPYR8SlTnDuZfgEruBWJfVNiU=";
   cmdGen = "pulumi-tfgen-yandex";
   cmdRes = "pulumi-resource-yandex";
   extraLdflags = [
-    "-X github.com/regrau/${repo}/provider/pkg/version.Version=v${version}"
+    "-X=github.com/regrau/${repo}/provider/pkg/version.Version=v${version}"
   ];
   __darwinAllowLocalNetworking = true;
   env.GOWORK = "off";
   meta = with lib; {
     description = "Unofficial Yandex Cloud Resource Provider";
+    mainProgram = "pulumi-resource-yandex";
     homepage = "https://github.com/Regrau/pulumi-yandex";
     license = licenses.asl20;
     maintainers = with maintainers; [
@@ -27,6 +28,5 @@ mkPulumiPackage rec {
       veehaitch
       trundle
     ];
-    mainProgram = cmdRes;
   };
 }
