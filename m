From: "FliegendeWurst" <arne.keller@posteo.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] codec2: mark cross as broken
Date: Wed, 26 Mar 2025 13:10:52 +0000
Message-ID: <393389.patch.bd00d7fafb81@nixpkgs.nixlore.dev>
In-Reply-To: <393389@nixpkgs.nixlore.dev>
References: <393389@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/393389/commits/bd00d7fafb81f19e3e831275c33d86b96cb156e3
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/co/codec2/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/co/codec2/package.nix b/pkgs/by-name/co/codec2/package.nix
index f5c82cfb8a51..c7e001de04d7 100644
--- a/pkgs/by-name/co/codec2/package.nix
+++ b/pkgs/by-name/co/codec2/package.nix
@@ -48,5 +48,7 @@ stdenv.mkDerivation rec {
     license = licenses.lgpl21Only;
     platforms = platforms.unix;
     maintainers = with maintainers; [ markuskowa ];
+    # generate_codebook only built for host platform
+    broken = !stdenv.buildPlatform.canExecute stdenv.hostPlatform;
   };
 }
