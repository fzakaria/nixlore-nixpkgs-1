From: "Mikael Voss" <mvs@nyantec.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] kappanhang: provide update script
Date: Fri, 14 Feb 2025 11:55:30 +0000
Message-ID: <382022.patch.868ebd68e6f5@nixpkgs.nixlore.dev>
In-Reply-To: <382022@nixpkgs.nixlore.dev>
References: <382022@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/382022/commits/868ebd68e6f5cdec3bdac6a3336bf29a6bf70218
X-GitHub-Login: illdefined
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ka/kappanhang/package.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/by-name/ka/kappanhang/package.nix b/pkgs/by-name/ka/kappanhang/package.nix
index a397ebbce694..7dd736dd30b4 100644
--- a/pkgs/by-name/ka/kappanhang/package.nix
+++ b/pkgs/by-name/ka/kappanhang/package.nix
@@ -4,6 +4,7 @@
   fetchFromGitHub,
   pkg-config,
   pulseaudio,
+  nix-update-script,
 }:
 
 buildGoModule rec {
@@ -22,6 +23,8 @@ buildGoModule rec {
   nativeBuildInputs = [ pkg-config ];
   buildInputs = [ pulseaudio ];
 
+  passthru.updateScript = nix-update-script { };
+
   meta = {
     homepage = "https://github.com/nonoo/kappanhang";
     description = "Remote control for Icom radio transceivers";
