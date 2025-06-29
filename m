From: "Florian Klink" <flokli@flokli.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] speakersafetyd: drop User=speakersafetyd line
Date: Sun, 29 Jun 2025 13:49:09 +0000
Message-ID: <420996.patch.49f6d0edbed3@nixpkgs.nixlore.dev>
In-Reply-To: <420996@nixpkgs.nixlore.dev>
References: <420996@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/420996/commits/49f6d0edbed313d9d25f35e514adacafa3f94144
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The NixOS module, living in nix-community/nixos-apple-silicon, doesn't
set up this user, and it's ok for now to just keep running as root.

Long-term, speakersafetyd should support running via DynamicUser=yes,
see the discussion in https://github.com/AsahiLinux/speakersafetyd/pull/26.
---
 pkgs/by-name/sp/speakersafetyd/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/sp/speakersafetyd/package.nix b/pkgs/by-name/sp/speakersafetyd/package.nix
index ec73d4cbd676..bd845006d12c 100644
--- a/pkgs/by-name/sp/speakersafetyd/package.nix
+++ b/pkgs/by-name/sp/speakersafetyd/package.nix
@@ -34,6 +34,8 @@ rustPlatform.buildRustPackage (finalAttrs: {
 
   postPatch = ''
     substituteInPlace speakersafetyd.service \
+      --replace-fail "User=speakersafetyd" \
+                     "" \
       --replace-fail "/usr" \
                      "$out"
 
