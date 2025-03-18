From: "Pol Dellaiera" <pol.dellaiera@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 11/11] netbird: disable `installCheck` for `netbird-ui` only
Date: Tue, 18 Mar 2025 15:17:19 +0000
Message-ID: <390989.patch.cfef6f9cdfb8@nixpkgs.nixlore.dev>
In-Reply-To: <390989@nixpkgs.nixlore.dev>
References: <390989@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/390989/commits/cfef6f9cdfb8ec08e39ec796127d0611fe96cd43
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ne/netbird/package.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/ne/netbird/package.nix b/pkgs/by-name/ne/netbird/package.nix
index a6f8053174e0..121728929232 100644
--- a/pkgs/by-name/ne/netbird/package.nix
+++ b/pkgs/by-name/ne/netbird/package.nix
@@ -100,7 +100,8 @@ buildGoModule (finalAttrs: {
   ];
   versionCheckProgram = "${placeholder "out"}/bin/${finalAttrs.meta.mainProgram}";
   versionCheckProgramArg = "version";
-  doInstallCheck = true;
+  # Disabled for the `netbird-ui` version because it does a network request.
+  doInstallCheck = !ui;
 
   passthru = {
     tests = {
