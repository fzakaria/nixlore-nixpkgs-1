From: "Acid Bong" <acidbong@tilde.club>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/firefox: remove redundant policies
Date: Tue, 15 Apr 2025 09:27:29 +0000
Message-ID: <398811.patch.6125494ca6c1@nixpkgs.nixlore.dev>
In-Reply-To: <398811@nixpkgs.nixlore.dev>
References: <398811@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/398811/commits/6125494ca6c114b033d5ceebbedb2dbecf55fc3a
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`DisableAppUpdate = true` is already set in the wrapper:
https://github.com/NixOS/nixpkgs/blob/master/pkgs/applications/networking/browsers/firefox/wrapper.nix#L154
---
 nixos/modules/programs/firefox.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/nixos/modules/programs/firefox.nix b/nixos/modules/programs/firefox.nix
index b041e1d072b0..e03bd655d799 100644
--- a/nixos/modules/programs/firefox.nix
+++ b/nixos/modules/programs/firefox.nix
@@ -337,7 +337,6 @@ in
 
       # Preferences are converted into a policy
       programs.firefox.policies = {
-        DisableAppUpdate = true;
         Preferences = (
           builtins.mapAttrs (_: value: {
             Value = value;
