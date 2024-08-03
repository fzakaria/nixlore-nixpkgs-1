From: "Emily" <vcs@emily.moe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 02/14] libsamplerate: mark broken on MinGW
Date: Sat, 03 Aug 2024 17:50:40 +0000
Message-ID: <332035.patch.2543d1581728@nixpkgs.nixlore.dev>
In-Reply-To: <332035@nixpkgs.nixlore.dev>
References: <332035@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/332035/commits/2543d1581728b37c4f35e2dfef1c7ecf2a68fb5a
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This should work in principle, but fails in practice.
---
 pkgs/development/libraries/libsamplerate/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/libraries/libsamplerate/default.nix b/pkgs/development/libraries/libsamplerate/default.nix
index bebe6c591ba4..45cd9d091dd0 100644
--- a/pkgs/development/libraries/libsamplerate/default.nix
+++ b/pkgs/development/libraries/libsamplerate/default.nix
@@ -32,5 +32,7 @@ in stdenv.mkDerivation rec {
     license     = licenses.bsd2;
     maintainers = with maintainers; [ lovek323 ];
     platforms   = platforms.all;
+    # Linker is unhappy with the `.def` file.
+    broken      = stdenv.hostPlatform.isMinGW;
   };
 }
