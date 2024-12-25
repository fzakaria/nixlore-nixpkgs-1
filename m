From: "Fernando Rodrigues" <alpha@sigmasquadron.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] music-player: set broken on Darwin
Date: Wed, 25 Dec 2024 21:54:09 +0000
Message-ID: <368209.patch.c71bbb75c83a@nixpkgs.nixlore.dev>
In-Reply-To: <368209@nixpkgs.nixlore.dev>
References: <368209@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/368209/commits/c71bbb75c83a2f73b34a6a6b8bed6945b2930235
X-GitHub-Login: SigmaSquadron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/RustAudio/coreaudio-sys/issues/25

Signed-off-by: Fernando Rodrigues <alpha@sigmasquadron.net>
---
 pkgs/by-name/mu/music-player/package.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/by-name/mu/music-player/package.nix b/pkgs/by-name/mu/music-player/package.nix
index 3ff1da09e451..f08f408507c3 100644
--- a/pkgs/by-name/mu/music-player/package.nix
+++ b/pkgs/by-name/mu/music-player/package.nix
@@ -45,6 +45,9 @@ rustPlatform.buildRustPackage rec {
     changelog = "https://github.com/tsirysndr/music-player/releases/tag/v${version}";
     license = lib.licenses.mit;
     maintainers = [ lib.maintainers.sigmasquadron ];
+    # A rust crate this project depends on is broken upstream on Darwin:
+    # https://github.com/RustAudio/coreaudio-sys/issues/25
+    badPlatforms = [ lib.systems.inspect.patterns.isDarwin ];
     mainProgram = "music-player";
   };
 }
