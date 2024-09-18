From: "r-vdp" <ramses@well-founded.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] wayprompt: fix the wayprompt-ssh-askpass script
Date: Wed, 18 Sep 2024 10:50:35 +0000
Message-ID: <342767.patch.21b4e45ef80b@nixpkgs.nixlore.dev>
In-Reply-To: <342767@nixpkgs.nixlore.dev>
References: <342767@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/342767/commits/21b4e45ef80bdb1da2f55c2f12e67f7c42db4cea
X-GitHub-Login: r-vdp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/wa/wayprompt/package.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/by-name/wa/wayprompt/package.nix b/pkgs/by-name/wa/wayprompt/package.nix
index ac4fdd35bfbc..6079149de5ae 100644
--- a/pkgs/by-name/wa/wayprompt/package.nix
+++ b/pkgs/by-name/wa/wayprompt/package.nix
@@ -47,6 +47,11 @@ stdenv.mkDerivation (finalAttrs: {
     "${finalAttrs.deps}"
   ];
 
+  postFixup = ''
+    substituteInPlace $out/bin/wayprompt-ssh-askpass \
+      --replace-fail wayprompt $out/bin/wayprompt
+  '';
+
   meta = {
     homepage = "https://git.sr.ht/~leon_plickat/wayprompt";
     description = "Multi-purpose (password-)prompt tool for Wayland";
