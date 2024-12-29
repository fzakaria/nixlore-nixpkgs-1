From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] obconf: set strictDeps = true
Date: Sun, 29 Dec 2024 11:44:13 +0000
Message-ID: <369085.patch.f751ac8d906e@nixpkgs.nixlore.dev>
In-Reply-To: <369085@nixpkgs.nixlore.dev>
References: <369085@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/369085/commits/f751ac8d906ea89d0641bf72a12262abd21fc299
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ob/obconf/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/ob/obconf/package.nix b/pkgs/by-name/ob/obconf/package.nix
index 7d34f991361c..e35e4d2fc7f1 100644
--- a/pkgs/by-name/ob/obconf/package.nix
+++ b/pkgs/by-name/ob/obconf/package.nix
@@ -40,6 +40,8 @@ stdenv.mkDerivation (finalAttrs: {
     openbox
   ];
 
+  strictDeps = true;
+
   postPatch = ''
     substituteInPlace configure.ac --replace-fail 2.0.4 ${finalAttrs.version}
   '';
