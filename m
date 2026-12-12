From: "cinereal" <cinereal@riseup.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 03/10] mpv-subs-popout: install desktop entry
Date: Sat, 12 Dec 2026 17:28:28 +0000
Message-ID: <601434.patch.1106417babd4@nixpkgs.nixlore.dev>
In-Reply-To: <601434@nixpkgs.nixlore.dev>
References: <601434@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601434/commits/1106417babd4c53b3b50dfd91327c01fcf014372
X-GitHub-Login: KiaraGrouwstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Install the upstream desktop entry and the SVG icon.

Assisted-by: Claude:claude-fable-5-2
---
 pkgs/by-name/mp/mpv-subs-popout/package.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/by-name/mp/mpv-subs-popout/package.nix b/pkgs/by-name/mp/mpv-subs-popout/package.nix
index 3de09f2b11a3..90fbfbf5c38e 100644
--- a/pkgs/by-name/mp/mpv-subs-popout/package.nix
+++ b/pkgs/by-name/mp/mpv-subs-popout/package.nix
@@ -25,6 +25,11 @@ rustPlatform.buildRustPackage (finalAttrs: {
   ];
   buildInputs = [ openssl ];
 
+  postInstall = ''
+    install -Dm644 share/mpv-subs-popout.desktop -t $out/share/applications
+    install -Dm644 share/mpv-subs-popout.svg -t $out/share/icons/hicolor/scalable/apps
+  '';
+
   meta = {
     description = "Little application that makes it possible to display mpv's subs anywhere you want. With translation features";
     homepage = "https://github.com/sdaqo/mpv-subs-popout";
