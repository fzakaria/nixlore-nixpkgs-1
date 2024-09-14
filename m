From: "Jared Baur" <jaredbaur@fastmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] unbook: add git updater
Date: Sat, 14 Sep 2024 04:14:47 +0000
Message-ID: <341741.patch.97e08eb079a9@nixpkgs.nixlore.dev>
In-Reply-To: <341741@nixpkgs.nixlore.dev>
References: <341741@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/341741/commits/97e08eb079a9d7bb33e5a815ad5e3dc8b680d74e
X-GitHub-Login: jmbaur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/un/unbook/package.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/by-name/un/unbook/package.nix b/pkgs/by-name/un/unbook/package.nix
index 30e72eb4dfed..3c50f83d5a5e 100644
--- a/pkgs/by-name/un/unbook/package.nix
+++ b/pkgs/by-name/un/unbook/package.nix
@@ -4,6 +4,7 @@
   fetchFromGitHub,
   makeWrapper,
   calibre,
+  gitUpdater,
 }:
 
 rustPlatform.buildRustPackage rec {
@@ -25,6 +26,8 @@ rustPlatform.buildRustPackage rec {
     wrapProgram $out/bin/unbook --prefix PATH : ${lib.makeBinPath [ calibre ]}
   '';
 
+  passthru.updateScript = gitUpdater { };
+
   meta = with lib; {
     description = "Ebook to self-contained-HTML converter";
     homepage = "https://unbook.ludios.org";
