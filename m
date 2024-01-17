From: "superherointj" <5861043+superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pkgsMusl.ponyc: mark broken for musl
Date: Wed, 17 Jan 2024 22:14:01 +0000
Message-ID: <281641.patch.fd27cf3c9a31@nixpkgs.nixlore.dev>
In-Reply-To: <281641@nixpkgs.nixlore.dev>
References: <281641@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/281641/commits/fd27cf3c9a31e5826859997331f9bbd4f2567353
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Tracking issue: https://github.com/NixOS/nixpkgs/issues/281592

Error: pop_var_context: head of shell_variables not a function context
---
 pkgs/development/compilers/ponyc/default.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/development/compilers/ponyc/default.nix b/pkgs/development/compilers/ponyc/default.nix
index c7008ec22a8a..46bb9f95b167 100644
--- a/pkgs/development/compilers/ponyc/default.nix
+++ b/pkgs/development/compilers/ponyc/default.nix
@@ -111,5 +111,9 @@ stdenv.mkDerivation (rec {
     license = licenses.bsd2;
     maintainers = with maintainers; [ kamilchm patternspandemic redvers ];
     platforms = [ "x86_64-linux" "x86_64-darwin" "aarch64-linux" "aarch64-darwin" ];
+    # Broken for Musl at 2024-01-17. Tracking issue:
+    # https://github.com/NixOS/nixpkgs/issues/281592
+    # Error: pop_var_context: head of shell_variables not a function context
+    broken = stdenv.hostPlatform.isMusl;
   };
 })
