From: "r-vdp" <ramses@well-founded.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] niri: avoid flaky tests
Date: Sun, 12 Jan 2025 07:57:26 +0000
Message-ID: <373130.patch.a478143064c0@nixpkgs.nixlore.dev>
In-Reply-To: <373130@nixpkgs.nixlore.dev>
References: <373130@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/373130/commits/a478143064c0fe370f27f88e464bad2f6aaa5932
X-GitHub-Login: r-vdp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

See https://github.com/YaLTeR/niri/issues/953
---
 pkgs/by-name/ni/niri/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/ni/niri/package.nix b/pkgs/by-name/ni/niri/package.nix
index 5fa4d336df29..50b239e857a4 100644
--- a/pkgs/by-name/ni/niri/package.nix
+++ b/pkgs/by-name/ni/niri/package.nix
@@ -104,6 +104,8 @@ rustPlatform.buildRustPackage rec {
 
   preCheck = ''
     export XDG_RUNTIME_DIR=$(mktemp -d)
+    # See https://github.com/YaLTeR/niri/issues/953
+    export RAYON_NUM_THREADS=1
   '';
 
   passthru = {
