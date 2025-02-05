From: "Morgan Jones" <me@numin.it>
To: nixpkgs@nixlore.dev
Subject: [PATCH 12/15] androidenv: prefer local build for fetching packages
Date: Wed, 05 Feb 2025 08:21:58 +0000
Message-ID: <379534.patch.57ba098c89f8@nixpkgs.nixlore.dev>
In-Reply-To: <379534@nixpkgs.nixlore.dev>
References: <379534@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/379534/commits/57ba098c89f8c54f4fea1656fba64c6b9fab6bbb
X-GitHub-Login: numinit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/mobile/androidenv/compose-android-packages.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/mobile/androidenv/compose-android-packages.nix b/pkgs/development/mobile/androidenv/compose-android-packages.nix
index 9a36b1e99137..d52cf0d8aaec 100644
--- a/pkgs/development/mobile/androidenv/compose-android-packages.nix
+++ b/pkgs/development/mobile/androidenv/compose-android-packages.nix
@@ -163,6 +163,7 @@ let
               archive:
               (fetchurl {
                 inherit (archive) url sha1;
+                preferLocalBuild = true;
                 passthru = {
                   info = packageInfo;
                 };
