From: "FliegendeWurst" <arne.keller@posteo.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libpsm2: mark musl as broken
Date: Sat, 29 Mar 2025 10:58:40 +0000
Message-ID: <394275.patch.cbd704ca1c88@nixpkgs.nixlore.dev>
In-Reply-To: <394275@nixpkgs.nixlore.dev>
References: <394275@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/394275/commits/cbd704ca1c88bfe456e8e320b18d163320a98f33
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libpsm2/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/li/libpsm2/package.nix b/pkgs/by-name/li/libpsm2/package.nix
index e7591afaf2b9..45ae93c032c8 100644
--- a/pkgs/by-name/li/libpsm2/package.nix
+++ b/pkgs/by-name/li/libpsm2/package.nix
@@ -53,5 +53,7 @@ stdenv.mkDerivation rec {
     ];
     platforms = [ "x86_64-linux" ];
     maintainers = [ maintainers.bzizou ];
+    # uses __off64_t, srand48_r, lrand48_r, drand48_r
+    broken = stdenv.hostPlatform.isMusl;
   };
 }
