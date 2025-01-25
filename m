From: "Moraxyc" <i@qaq.li>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] cadabra2: disable on darwin
Date: Sat, 25 Jan 2025 17:29:03 +0000
Message-ID: <376756.patch.85fe18fe7ad6@nixpkgs.nixlore.dev>
In-Reply-To: <376756@nixpkgs.nixlore.dev>
References: <376756@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/376756/commits/85fe18fe7ad69642472ab67b2f329c158886a6b2
X-GitHub-Login: Moraxyc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ca/cadabra2/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/ca/cadabra2/package.nix b/pkgs/by-name/ca/cadabra2/package.nix
index 183634f80b93..772f78309549 100644
--- a/pkgs/by-name/ca/cadabra2/package.nix
+++ b/pkgs/by-name/ca/cadabra2/package.nix
@@ -130,5 +130,7 @@ stdenv.mkDerivation (finalAttrs: {
     maintainers = with lib.maintainers; [ moraxyc ];
     mainProgram = "cadabra2";
     platforms = lib.platforms.unix;
+    # glibmm not found
+    broken = stdenv.hostPlatform.isDarwin;
   };
 })
