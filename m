From: "HackerNCoder" <hackerncoder@encryptionin.space>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/printing: set wantedBy to printer.target if startWhenNeeded
Date: Sat, 23 Nov 2024 14:29:05 +0000
Message-ID: <358452.patch.99c06e46e2cb@nixpkgs.nixlore.dev>
In-Reply-To: <358452@nixpkgs.nixlore.dev>
References: <358452@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/358452/commits/99c06e46e2cb7bca154c7c9345f49e0c5a49b64c
X-GitHub-Login: hackerncoder
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Upstream sets wantedBy to [ multi-user.target printer.target ] so old option
would always start cups on multi-user.target
---
 nixos/modules/services/printing/cupsd.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/services/printing/cupsd.nix b/nixos/modules/services/printing/cupsd.nix
index a1fb0b3951e4..299bdf0fffe7 100644
--- a/nixos/modules/services/printing/cupsd.nix
+++ b/nixos/modules/services/printing/cupsd.nix
@@ -375,7 +375,7 @@ in
     };
 
     systemd.services.cups =
-      { wantedBy = optionals (!cfg.startWhenNeeded) [ "multi-user.target" ];
+      { wantedBy = optionals (cfg.startWhenNeeded) [ "printer.target" ];
         wants = [ "network.target" ];
         after = [ "network.target" ];
 
