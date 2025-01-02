From: "misumisumi" <dragon511southern@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] chntpw: patch to build with gcc14
Date: Thu, 02 Jan 2025 08:03:37 +0000
Message-ID: <370154.patch.4daba66b8502@nixpkgs.nixlore.dev>
In-Reply-To: <370154@nixpkgs.nixlore.dev>
References: <370154@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/370154/commits/4daba66b850225c9de833083f8d898c61b5029fd
X-GitHub-Login: misumisumi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ch/chntpw/package.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/by-name/ch/chntpw/package.nix b/pkgs/by-name/ch/chntpw/package.nix
index 6687cd9ad693..603120053e27 100644
--- a/pkgs/by-name/ch/chntpw/package.nix
+++ b/pkgs/by-name/ch/chntpw/package.nix
@@ -58,6 +58,11 @@ stdenv.mkDerivation rec {
       url = "https://sources.debian.org/data/main/c/chntpw/140201-1/debian/patches/14_improve_description";
       sha256 = "11y5kc4dh4zv24nkb0jw2zwlifx6nzsd4jbizn63l6dbpqgb25rs";
     })
+    (fetchpatch {
+      name = "17_hexdump-pointer-type.patch";
+      url = "https://git.launchpad.net/ubuntu/+source/chntpw/plain/debian/patches/17_hexdump-pointer-type.patch?id=aed501c87499f403293e7b9f505277567c2f3b52";
+      sha256 = "sha256-ir9LFl8FJq141OwF5SbyVMtjQ1kTMH1NXlHl0XZq7m8=";
+    })
   ];
 
   installPhase = ''
