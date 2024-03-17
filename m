From: "Aaron Jheng" <wentworth@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] neard: mark as broken
Date: Sun, 17 Mar 2024 14:42:07 +0000
Message-ID: <296673.patch.e2f4327fd754@nixpkgs.nixlore.dev>
In-Reply-To: <296673@nixpkgs.nixlore.dev>
References: <296673@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/296673/commits/e2f4327fd75420ed031be191281df8ffc3fa5fc4
X-GitHub-Login: aaronjheng
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/neard/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/servers/neard/default.nix b/pkgs/servers/neard/default.nix
index a62746700968..6518e8694f4c 100644
--- a/pkgs/servers/neard/default.nix
+++ b/pkgs/servers/neard/default.nix
@@ -72,5 +72,7 @@ stdenv.mkDerivation rec {
     license = licenses.gpl2Only;
     maintainers = with maintainers; [ ];
     platforms = platforms.unix;
+    # error: wcwidth-0.2.13 not supported for interpreter python2.7
+    broken = true; # Added 2024-03-17
   };
 }
