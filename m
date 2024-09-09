From: "r-vdp" <ramses@well-founded.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] mako: include systemd user service
Date: Mon, 09 Sep 2024 22:00:47 +0000
Message-ID: <340872.patch.d1ad5dd37526@nixpkgs.nixlore.dev>
In-Reply-To: <340872@nixpkgs.nixlore.dev>
References: <340872@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/340872/commits/d1ad5dd375267e9000d45c0bfd9ff60c103a37a1
X-GitHub-Login: r-vdp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ma/mako/package.nix | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/pkgs/by-name/ma/mako/package.nix b/pkgs/by-name/ma/mako/package.nix
index dbd6b7a08f77..a7c410be4dc2 100644
--- a/pkgs/by-name/ma/mako/package.nix
+++ b/pkgs/by-name/ma/mako/package.nix
@@ -44,6 +44,13 @@ stdenv.mkDerivation (finalAttrs: {
     )
   '';
 
+  postInstall = ''
+    mkdir -p $out/lib/systemd/user
+    substitute $src/contrib/systemd/mako.service $out/lib/systemd/user/mako.service \
+      --replace-fail '/usr/bin' "$out/bin"
+    chmod 0644 $out/lib/systemd/user/mako.service
+  '';
+
   meta = {
     description = "Lightweight Wayland notification daemon";
     homepage = "https://wayland.emersion.fr/mako/";
