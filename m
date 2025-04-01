From: "Defelo" <mail@defelo.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] synapse-admin: add updateScript
Date: Tue, 01 Apr 2025 20:09:39 +0000
Message-ID: <395273.patch.bdcdeb711149@nixpkgs.nixlore.dev>
In-Reply-To: <395273@nixpkgs.nixlore.dev>
References: <395273@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/395273/commits/bdcdeb7111490f682ffbdced5e94c996593ac853
X-GitHub-Login: Defelo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sy/synapse-admin/package.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/by-name/sy/synapse-admin/package.nix b/pkgs/by-name/sy/synapse-admin/package.nix
index 6142b758f89c..6fdb92e96d17 100644
--- a/pkgs/by-name/sy/synapse-admin/package.nix
+++ b/pkgs/by-name/sy/synapse-admin/package.nix
@@ -5,6 +5,7 @@
   nodejs,
   yarn-berry,
   cacert,
+  nix-update-script,
   formats,
   baseUrl ? null,
 }:
@@ -123,6 +124,8 @@ stdenv.mkDerivation (finalAttrs: {
     runHook postInstall
   '';
 
+  passthru.updateScript = nix-update-script { };
+
   meta = {
     description = "Admin UI for Synapse Homeservers";
     homepage = "https://github.com/Awesome-Technologies/synapse-admin";
