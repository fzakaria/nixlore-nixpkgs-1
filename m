From: "Felix Leitz" <felix.leitz@active-group.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] Use flag in makeWrapper to build in prod mode.
Date: Mon, 08 Jan 2024 17:31:45 +0000
Message-ID: <279645.patch.4899a5f7ac54@nixpkgs.nixlore.dev>
In-Reply-To: <279645@nixpkgs.nixlore.dev>
References: <279645@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/279645/commits/4899a5f7ac54df024445856b2605a71c73f68571
X-GitHub-Login: lzszt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../instant-messengers/mattermost-desktop/default.nix         | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/networking/instant-messengers/mattermost-desktop/default.nix b/pkgs/applications/networking/instant-messengers/mattermost-desktop/default.nix
index f5544ab79157..6de042f058ae 100644
--- a/pkgs/applications/networking/instant-messengers/mattermost-desktop/default.nix
+++ b/pkgs/applications/networking/instant-messengers/mattermost-desktop/default.nix
@@ -55,8 +55,8 @@ stdenv.mkDerivation {
       --replace /share/mattermost-desktop/mattermost-desktop /bin/mattermost-desktop
 
     makeWrapper '${lib.getExe electron_28}' $out/bin/${pname} \
-      --add-flags $out/share/${pname}/app.asar
-
+      --add-flags $out/share/${pname}/app.asar \
+      --set-default ELECTRON_IS_DEV 0
     runHook postInstall
   '';
 
