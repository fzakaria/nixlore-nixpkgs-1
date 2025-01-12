From: "r-vdp" <ramses@well-founded.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] niri: avoid flaky tests
Date: Sun, 12 Jan 2025 09:20:51 +0000
Message-ID: <373132.patch.4126a9829ca9@nixpkgs.nixlore.dev>
In-Reply-To: <373132@nixpkgs.nixlore.dev>
References: <373132@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/373132/commits/4126a9829ca915454a79a30bbfd273ba38d5e189
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

See https://github.com/YaLTeR/niri/issues/953

(cherry picked from commit a478143064c0fe370f27f88e464bad2f6aaa5932)
---
 pkgs/by-name/ni/niri/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/ni/niri/package.nix b/pkgs/by-name/ni/niri/package.nix
index 111eb83e8599..847f446628c5 100644
--- a/pkgs/by-name/ni/niri/package.nix
+++ b/pkgs/by-name/ni/niri/package.nix
@@ -104,6 +104,8 @@ rustPlatform.buildRustPackage rec {
 
   preCheck = ''
     export XDG_RUNTIME_DIR=$(mktemp -d)
+    # See https://github.com/YaLTeR/niri/issues/953
+    export RAYON_NUM_THREADS=1
   '';
 
   passthru = {
