From: "Marco von Raumer" <marcovr@live.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pritunl-client: Add optional wireguard support
Date: Tue, 24 Jun 2025 19:38:45 +0000
Message-ID: <419665.patch.4e3a2b850b29@nixpkgs.nixlore.dev>
In-Reply-To: <419665@nixpkgs.nixlore.dev>
References: <419665@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/419665/commits/4e3a2b850b29d11139f68792dc2e854f349fe6fd
X-GitHub-Login: marcovr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pr/pritunl-client/package.nix | 13 ++++++++++++-
 1 file changed, 12 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/pr/pritunl-client/package.nix b/pkgs/by-name/pr/pritunl-client/package.nix
index 9698f60ab9d9..7f414355f9f8 100644
--- a/pkgs/by-name/pr/pritunl-client/package.nix
+++ b/pkgs/by-name/pr/pritunl-client/package.nix
@@ -17,6 +17,8 @@
   iproute2,
   openvpn,
   electron,
+  wireguard-tools,
+  withWireguard ? stdenv.hostPlatform.isLinux,
 }:
 let
   version = "1.3.4275.94";
@@ -97,10 +99,19 @@ let
                 --prefix PATH : ${lib.makeBinPath hookScriptsDeps} \
                 --add-flags "--setenv PATH \$PATH"
             '';
+        pritunlDeps =
+          [
+            openvpn-wrapped
+          ]
+          ++ lib.optionals withWireguard [
+            openresolv
+            coreutils
+            wireguard-tools
+          ];
       in
       lib.optionalString stdenv.hostPlatform.isLinux ''
         wrapProgram $out/bin/pritunl-client-service \
-          --prefix PATH : "${lib.makeBinPath ([ openvpn-wrapped ])}"
+          --prefix PATH : "${lib.makeBinPath pritunlDeps}"
       '';
     passthru.updateScript = nix-update-script { };
   };
