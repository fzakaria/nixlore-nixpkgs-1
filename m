From: "James Atkins" <james@jamesatkins.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/8] Fix FOD hashes for mpm 2024.4
Date: Sun, 17 Nov 2024 23:12:06 +0000
Message-ID: <356831.patch.7c4ba482d8dc@nixpkgs.nixlore.dev>
In-Reply-To: <356831@nixpkgs.nixlore.dev>
References: <356831@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/356831/commits/7c4ba482d8dcdbb506d0805f9f99019c70c45a97
X-GitHub-Login: james-atkins
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

mpm 2024.4 now bundles mpm with the downloaded files. Remove this so the
FOD hashes are the same as prior mpm versions.
---
 pkgs/applications/science/math/matlab/fetcher.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/applications/science/math/matlab/fetcher.nix b/pkgs/applications/science/math/matlab/fetcher.nix
index bb035246decf..36d3db3c5c57 100644
--- a/pkgs/applications/science/math/matlab/fetcher.nix
+++ b/pkgs/applications/science/math/matlab/fetcher.nix
@@ -29,6 +29,10 @@ stdenvNoCC.mkDerivation {
     # As mpm is bubblewrapped, it cannot write to $out directly
     # https://github.com/NixOS/nixpkgs/issues/239017
     ${lib.getExe matlab-package-manager} download --release "$version" --platforms glnxa64 --destination matlab --products "''${products[@]}"
+
+    # mpm 2024.4 now bundles mpm with the downloaded files. Remove this so the hashes are the same as prior mpm versions.
+    rm -rf matlab/mpm
+
     mv matlab $out
   '';
 
