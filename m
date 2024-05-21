From: "Jon" <16549839+gnuion@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/8] Update pkgs/by-name/ch/chart-releaser/package.nix
Date: Tue, 21 May 2024 11:51:10 +0000
Message-ID: <313376.patch.5be3a42d0589@nixpkgs.nixlore.dev>
In-Reply-To: <313376@nixpkgs.nixlore.dev>
References: <313376@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/313376/commits/5be3a42d058955a7e11d171a6f9c7049819a94ca
X-GitHub-Login: gnuion
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Dawid Dziurla <dawidd0811@gmail.com>
---
 pkgs/by-name/ch/chart-releaser/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/ch/chart-releaser/package.nix b/pkgs/by-name/ch/chart-releaser/package.nix
index 1f055d88c660..f76ba1922e40 100644
--- a/pkgs/by-name/ch/chart-releaser/package.nix
+++ b/pkgs/by-name/ch/chart-releaser/package.nix
@@ -29,7 +29,7 @@ buildGoModule rec {
 
   postPatch = ''
     substituteInPlace pkg/config/config.go \
-      --replace "\"/etc/ct\"," "\"$out/etc/ct\","
+      --replace-fail "/etc/cr" "$out/etc/cr"
   '';
 
   # https://github.com/helm/chart-releaser/blob/fa01315c4668d4fca627a5afc67409e31b27305c/.goreleaser.yml#L37
