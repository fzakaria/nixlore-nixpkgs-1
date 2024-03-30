From: "Anderson Torres" <torres.anderson.85@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 02/18] stdenv: set repository as an empty list by default
Date: Sat, 30 Mar 2024 17:50:16 +0000
Message-ID: <300286.patch.6609a772d1ef@nixpkgs.nixlore.dev>
In-Reply-To: <300286@nixpkgs.nixlore.dev>
References: <300286@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/300286/commits/6609a772d1ef5eed0982ceddc07e079a55244921
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/stdenv/generic/check-meta.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/stdenv/generic/check-meta.nix b/pkgs/stdenv/generic/check-meta.nix
index a8b43dbbfb4c..03c0488151e3 100644
--- a/pkgs/stdenv/generic/check-meta.nix
+++ b/pkgs/stdenv/generic/check-meta.nix
@@ -465,6 +465,10 @@ let
       # Let's have a clean always accessible version here.
       name = attrs.name or "${attrs.pname}-${attrs.version}";
 
+      # `repository` shall default to an empty list
+
+      repository = attrs.repository or [];
+
       # If the packager hasn't specified `outputsToInstall`, choose a default,
       # which is the name of `p.bin or p.out or p` along with `p.man` when
       # present.
