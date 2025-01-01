From: "Christoph Heiss" <christoph@c8h4.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] codeberg-pages: embed correct version number via ldflags
Date: Wed, 01 Jan 2025 16:53:05 +0000
Message-ID: <369999.patch.4c208b670e27@nixpkgs.nixlore.dev>
In-Reply-To: <369999@nixpkgs.nixlore.dev>
References: <369999@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/369999/commits/4c208b670e2785d989a50928f5ef6760be9ab08b
X-GitHub-Login: christoph-heiss
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Currently, `pages -v` just shows `pages-server version dev`.
With this, it becomes e.g. `pages-server version 6.2` as it should be.

Signed-off-by: Christoph Heiss <christoph@c8h4.io>
---
 pkgs/by-name/co/codeberg-pages/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/co/codeberg-pages/package.nix b/pkgs/by-name/co/codeberg-pages/package.nix
index 5a41ea3ef8ec..fc30528bba88 100644
--- a/pkgs/by-name/co/codeberg-pages/package.nix
+++ b/pkgs/by-name/co/codeberg-pages/package.nix
@@ -27,6 +27,8 @@ buildGoModule rec {
   ldflags = [
     "-s"
     "-w"
+    "-X"
+    "codeberg.org/codeberg/pages/server/version.Version=${version}"
   ];
 
   tags = [
