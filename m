From: "ghpzin" <ghpzin@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] darling: disable build on hydra
Date: Mon, 19 Aug 2024 12:22:56 +0000
Message-ID: <335800.patch.f5a28af0a0f5@nixpkgs.nixlore.dev>
In-Reply-To: <335800@nixpkgs.nixlore.dev>
References: <335800@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/335800/commits/f5a28af0a0f5b172d5ba6d11860df86e85fbdddf
X-GitHub-Login: ghpzin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/emulators/darling/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/applications/emulators/darling/default.nix b/pkgs/applications/emulators/darling/default.nix
index 3d396e07e359..28a7a7446694 100644
--- a/pkgs/applications/emulators/darling/default.nix
+++ b/pkgs/applications/emulators/darling/default.nix
@@ -230,5 +230,6 @@ in stdenv.mkDerivation {
     maintainers = with maintainers; [ zhaofengli ];
     platforms = [ "x86_64-linux" ];
     mainProgram = "darling";
+    hydraPlatforms = [ ]; # src with submodules is 3.3G, hydra fails with "Output limit exceeded"
   };
 }
