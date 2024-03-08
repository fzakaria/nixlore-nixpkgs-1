From: "Maciej J" <mjarosie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] add go linker flags and specify bin path in subpackages instead of buildPhase
Date: Fri, 08 Mar 2024 22:40:51 +0000
Message-ID: <294367.patch.2302a3b07e66@nixpkgs.nixlore.dev>
In-Reply-To: <294367@nixpkgs.nixlore.dev>
References: <294367@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/294367/commits/2302a3b07e66cb9aea4be093fcd3f55607c9d67d
X-GitHub-Login: mjarosie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Nikolay Korotkiy <sikmir@disroot.org>
---
 pkgs/by-name/op/openfga/package.nix | 5 ++---
 1 file changed, 2 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/op/openfga/package.nix b/pkgs/by-name/op/openfga/package.nix
index 320bb3e4a270..ccf38606b0fe 100644
--- a/pkgs/by-name/op/openfga/package.nix
+++ b/pkgs/by-name/op/openfga/package.nix
@@ -12,7 +12,9 @@ buildGoModule rec {
   };
 
   vendorHash = "sha256-vUfyo7/mapAzNs6RV+GVj5gOPEpMypNNIkoUgnBYTjA=";
+  subPackages = [ "./cmd/openfga" ];
 
+  ldflags = [ "-s" "-w" "-X github.com/openfga/openfga/internal/build.Version=${version}" ];
   meta = with lib; {
     description = "A high performance and flexible authorization/permission engine built for developers and inspired by Google Zanzibar";
     homepage = "https://openfga.dev/";
@@ -21,7 +23,4 @@ buildGoModule rec {
     maintainers = with maintainers; [ mjarosie ];
   };
 
-  buildPhase = ''
-    go build -o $out/openfga ./cmd/openfga
-  '';
 }
