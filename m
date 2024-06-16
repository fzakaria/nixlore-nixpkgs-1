From: "Morgan Jones" <me@numin.it>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] android-studio: add sdk passthru
Date: Sun, 16 Jun 2024 06:35:52 +0000
Message-ID: <320193.patch.3646cda567da@nixpkgs.nixlore.dev>
In-Reply-To: <320193@nixpkgs.nixlore.dev>
References: <320193@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/320193/commits/3646cda567da64ce41f29bcf53d027dac23116aa
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit c1adf2f6c0f59af2502ae5d8ce45cf679193fe17)
---
 pkgs/applications/editors/android-studio/common.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/applications/editors/android-studio/common.nix b/pkgs/applications/editors/android-studio/common.nix
index ca7c4aa1bbdd..e18d19ad257f 100644
--- a/pkgs/applications/editors/android-studio/common.nix
+++ b/pkgs/applications/editors/android-studio/common.nix
@@ -260,6 +260,7 @@ let
       unwrapped = androidStudio;
       full = withSdk androidenv.androidPkgs.androidsdk;
       inherit withSdk;
+      sdk = androidSdk;
     };
     meta = with lib; {
       description = "The Official IDE for Android (${channel} channel)";
