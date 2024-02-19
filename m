From: "Mario Rodas" <marsam@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] plumber: build only main executable
Date: Mon, 19 Feb 2024 04:51:46 +0000
Message-ID: <289895.patch.8ee3d762fb9e@nixpkgs.nixlore.dev>
In-Reply-To: <289895@nixpkgs.nixlore.dev>
References: <289895@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/289895/commits/8ee3d762fb9e2c4f027fc2d6f83d849d16f4aca5
X-GitHub-Login: marsam
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Do not build development packages
---
 pkgs/by-name/pl/plumber/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/pl/plumber/package.nix b/pkgs/by-name/pl/plumber/package.nix
index 542af243b431..18bf66678a68 100644
--- a/pkgs/by-name/pl/plumber/package.nix
+++ b/pkgs/by-name/pl/plumber/package.nix
@@ -18,6 +18,8 @@ buildGoModule rec {
     export HOME="$(mktemp -d)"
   '';
 
+  subPackages = [ "." ];
+
   ldflags = [
     "-s"
     "-w"
