From: "Winter" <winter@winter.cafe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] edl: mark as unfree
Date: Wed, 16 Oct 2024 00:27:35 +0000
Message-ID: <348936.patch.c943cdbb16eb@nixpkgs.nixlore.dev>
In-Reply-To: <348936@nixpkgs.nixlore.dev>
References: <348936@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/348936/commits/c943cdbb16eb0e4b3c8d891c9363f9aebce68dc7
X-GitHub-Login: winterqt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

See https://github.com/NixOS/nixpkgs/issues/348931.

According to upstream, the loader blobs shipped with EDL are usually
illicitly obtained from vendors and sold [0].

[0]: https://github.com/bkerler/Loaders

(cherry picked from commit 978f4e458ff492d035bab86a0bee5501bc1c8ac3)
---
 pkgs/development/embedded/edl/default.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/embedded/edl/default.nix b/pkgs/development/embedded/edl/default.nix
index 2e1f09ffd208..c8745606b1aa 100644
--- a/pkgs/development/embedded/edl/default.nix
+++ b/pkgs/development/embedded/edl/default.nix
@@ -36,7 +36,8 @@ python3Packages.buildPythonPackage rec {
   meta = with lib; {
     homepage = "https://github.com/bkerler/edl";
     description = "Qualcomm EDL tool (Sahara / Firehose / Diag)";
-    license = licenses.mit;
+    # See https://github.com/NixOS/nixpkgs/issues/348931
+    license = licenses.unfree;
     maintainers = with maintainers; [ lorenz ];
     # Case-sensitive files in 'Loader' submodule
     broken = stdenv.isDarwin;
