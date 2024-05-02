From: "Benno Bielmeier" <nix@bbenno.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] vcv-rack: fix `nix run` execution
Date: Thu, 02 May 2024 11:20:13 +0000
Message-ID: <308501.patch.51517cbfbc9d@nixpkgs.nixlore.dev>
In-Reply-To: <308501@nixpkgs.nixlore.dev>
References: <308501@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/308501/commits/51517cbfbc9d1164bdfebe1fff4b00a67e251ae0
X-GitHub-Login: bbenno
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`nix run nixpkgs#vcv-rack` assumes the main program named "vcv-rack" but
it actually it is "Rack".
---
 pkgs/applications/audio/vcv-rack/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/applications/audio/vcv-rack/default.nix b/pkgs/applications/audio/vcv-rack/default.nix
index c086436de09f..8f107ee2cb9c 100644
--- a/pkgs/applications/audio/vcv-rack/default.nix
+++ b/pkgs/applications/audio/vcv-rack/default.nix
@@ -250,6 +250,7 @@ stdenv.mkDerivation rec {
     # no-derivatives clause
     license = with licenses; [ gpl3Plus cc-by-nc-40 unfreeRedistributable ];
     maintainers = with maintainers; [ nathyong jpotier ddelabru ];
+    mainProgram = "Rack";
     platforms = platforms.linux;
   };
 }
