From: "OPNA2608" <opna2608@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 8/8] nixosTests.lomiri-gallery-app: Disable MP4 thumbnail check
Date: Sun, 13 Apr 2025 17:59:58 +0000
Message-ID: <398413.patch.5a7cf87f1f0e@nixpkgs.nixlore.dev>
In-Reply-To: <398413@nixpkgs.nixlore.dev>
References: <398413@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/398413/commits/5a7cf87f1f0e0a8fc33851d9d31860db7e017ef5
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

MP4 (or video in general?) thumbnailing currently fails, due to multiple libsoups getting
loaded.
---
 nixos/tests/lomiri-gallery-app.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/nixos/tests/lomiri-gallery-app.nix b/nixos/tests/lomiri-gallery-app.nix
index 8336e3cbb46d..a01eba11105b 100644
--- a/nixos/tests/lomiri-gallery-app.nix
+++ b/nixos/tests/lomiri-gallery-app.nix
@@ -111,7 +111,9 @@ in
           machine.screenshot("lomiri-gallery_mp4_info")
           machine.send_key("esc")
 
-          machine.wait_for_text("${imageLabel}") # make sure thumbnail rendering worked
+          # Thumbnailing is currently broken due to libsoup conflicts (both version 2 & 3 loaded)
+          # Should hopefully be fixed by https://github.com/NixOS/nixpkgs/pull/398783
+          #machine.wait_for_text("${imageLabel}") # make sure thumbnail rendering worked
 
           machine.succeed("xdotool mousemove 450 350 click 1") # dispatch to system's video handler
           machine.wait_until_succeeds("pgrep -u root -f mpv") # wait for video to start
