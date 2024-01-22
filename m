From: "Jade Lovelace" <software@lfcode.ca>
To: nixpkgs@nixlore.dev
Subject: [PATCH 12/33] nixos/liquidsoap: fix liquidsoap under network-online dep fix
Date: Mon, 22 Jan 2024 05:30:26 +0000
Message-ID: <282795.patch.a081cf83c76d@nixpkgs.nixlore.dev>
In-Reply-To: <282795@nixpkgs.nixlore.dev>
References: <282795@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/282795/commits/a081cf83c76df83824960ec0210babb39781dbf7
X-GitHub-Login: lf-
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/audio/liquidsoap.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/nixos/modules/services/audio/liquidsoap.nix b/nixos/modules/services/audio/liquidsoap.nix
index 9e61a7979619..f8091f9f52ad 100644
--- a/nixos/modules/services/audio/liquidsoap.nix
+++ b/nixos/modules/services/audio/liquidsoap.nix
@@ -10,6 +10,7 @@ let
     let stream = builtins.getAttr name config.services.liquidsoap.streams; in
     { inherit name;
       value = {
+        wants = [ "network-online.target" ];
         after = [ "network-online.target" "sound.target" ];
         description = "${name} liquidsoap stream";
         wantedBy = [ "multi-user.target" ];
