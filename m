From: "Artem Klevtsov" <a.a.klevtsov@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] only open source modules
Date: Wed, 12 Feb 2025 13:59:20 +0000
Message-ID: <381463.patch.603dac0c3668@nixpkgs.nixlore.dev>
In-Reply-To: <381463@nixpkgs.nixlore.dev>
References: <381463@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/381463/commits/603dac0c36684019dd57581b178fc1f2a4260801
X-GitHub-Login: artemklevtsov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/re/redpanda-connect/package.nix | 10 +++++++---
 1 file changed, 7 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/re/redpanda-connect/package.nix b/pkgs/by-name/re/redpanda-connect/package.nix
index 67fbb3550e6f..6de99f1d6453 100644
--- a/pkgs/by-name/re/redpanda-connect/package.nix
+++ b/pkgs/by-name/re/redpanda-connect/package.nix
@@ -19,12 +19,12 @@ buildGoModule rec {
   proxyVendor = true;
 
   subPackages = [
-    "cmd/redpanda-connect"
+    "cmd/redpanda-connect-community"
   ];
 
   vendorHash = "sha256-blBwp4XEuah+rCj0EuOyK4r/DXd5Hv5A7/Z2W5wPZdE=";
 
-  #  doCheck = false;
+  # doCheck = false;
 
   ldflags = [
     "-s"
@@ -34,12 +34,16 @@ buildGoModule rec {
 
   passthru.updateScript = nix-update-script { };
 
+  postInstall = ''
+    ln -s $out/bin/redpanda-connect-community $out/bin/redpanda-connect
+  '';
+
   meta = {
     description = "Fancy stream processing made operationally mundane";
     mainProgram = "redpanda-connect";
     homepage = "https://www.redpanda.com/connect";
     changelog = "https://github.com/redpanda-data/connect/blob/v${version}/CHANGELOG.md";
-    license = lib.licenses.bsl11;
+    license = lib.licenses.asl20;
     maintainers = with lib.maintainers; [ sagikazarmark ];
   };
 }
