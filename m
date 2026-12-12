From: "cinereal" <cinereal@riseup.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 10/10] wleave: install desktop entry
Date: Sat, 12 Dec 2026 17:28:35 +0000
Message-ID: <601434.patch.8a5b062ccd3f@nixpkgs.nixlore.dev>
In-Reply-To: <601434@nixpkgs.nixlore.dev>
References: <601434@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601434/commits/8a5b062ccd3fee66eaf19726aa2976c4aba54daa
X-GitHub-Login: KiaraGrouwstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Install the upstream desktop entry.

Assisted-by: Claude:claude-fable-5-2
---
 pkgs/by-name/wl/wleave/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/wl/wleave/package.nix b/pkgs/by-name/wl/wleave/package.nix
index ffc52598a2cc..cc076925b13f 100644
--- a/pkgs/by-name/wl/wleave/package.nix
+++ b/pkgs/by-name/wl/wleave/package.nix
@@ -58,6 +58,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
   postInstall = ''
     install -Dm644 -t "$out/etc/wleave" {"style.css","layout.json"}
     install -Dm644 -t "$out/share/wleave/icons" icons/*
+    install -Dm644 -t "$out/share/applications" sh.natty.Wleave.desktop
 
     # Man pages are currently broken due to upstream scdoc syntax errors.
     # Disable generation until upstream fixes them.
