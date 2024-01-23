From: "Nora Breitmoser-Widdecke" <nora.breitmoser-widdecke@dlr.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] protege-distribution: set meta.mainProgram
Date: Tue, 23 Jan 2024 13:08:11 +0000
Message-ID: <283215.patch.b48d836ccd28@nixpkgs.nixlore.dev>
In-Reply-To: <283215@nixpkgs.nixlore.dev>
References: <283215@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/283215/commits/b48d836ccd28c9d71cc3f41be89e95ffeb57017f
X-GitHub-Login: puzzlewolf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Make `nix run nixpkgs#protege-distribution` work even though the binary is named `run-protege`.
---
 pkgs/development/web/protege-distribution/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/web/protege-distribution/default.nix b/pkgs/development/web/protege-distribution/default.nix
index 3051c80f473b..b82f45692ee1 100644
--- a/pkgs/development/web/protege-distribution/default.nix
+++ b/pkgs/development/web/protege-distribution/default.nix
@@ -78,5 +78,6 @@ stdenv.mkDerivation rec {
     maintainers = with maintainers; [ nessdoor ];
     license = with licenses; [ asl20 bsd2 epl10 lgpl3 ];
     platforms = platforms.linux;
+    mainProgram = "run-protege";
   };
 }
