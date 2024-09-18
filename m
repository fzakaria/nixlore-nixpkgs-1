From: "ghpzin" <ghpzin@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/tests/sunshine: fix test
Date: Wed, 18 Sep 2024 14:28:27 +0000
Message-ID: <342813.patch.7fae7361cc5c@nixpkgs.nixlore.dev>
In-Reply-To: <342813@nixpkgs.nixlore.dev>
References: <342813@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/342813/commits/7fae7361cc5c90d6085bf96efa07eb2a401af1e9
X-GitHub-Login: ghpzin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- change text in `wait_for_console_text` to prevent sending curl with
pairing response before moonlight can accept it
- remove "close moonlight" step as next window stays on top in
fullscreen, previous window with pairing result does not interfere
with test. Otherwise it needs OCR or some other way to only do
`send_key("kp_enter")` after "Pairing complete" window is visible.
- add different ways to increase chances of successfull OCR: hide icewm
panel, gxmessage window takes full screen without titlebar or buttons,
black background, white foreground, consolas font,"ABC" text
- add `wait_for_console_text` to only run OCR after window is visible
---
 nixos/tests/sunshine.nix | 16 ++++++++++------
 1 file changed, 10 insertions(+), 6 deletions(-)

diff --git a/nixos/tests/sunshine.nix b/nixos/tests/sunshine.nix
index 7c7e86de203a..b371f6965c09 100644
--- a/nixos/tests/sunshine.nix
+++ b/nixos/tests/sunshine.nix
@@ -4,6 +4,7 @@ import ./make-test-python.nix ({ pkgs, lib, ... }: {
     # test is flaky on aarch64
     broken = pkgs.stdenv.isAarch64;
     maintainers = [ lib.maintainers.devusb ];
+    timeout = 600;
   };
 
   nodes.sunshine = { config, pkgs, ... }: {
@@ -52,19 +53,22 @@ import ./make-test-python.nix ({ pkgs, lib, ... }: {
 
     # initiate pairing from moonlight
     moonlight.execute("moonlight pair sunshine --pin 1234 >&2 & disown")
-    moonlight.wait_for_console_text("Executing request")
+    moonlight.wait_for_console_text("Executing request.*pair")
 
     # respond to pairing request from sunshine
-    sunshine.succeed("curl --insecure -u sunshine:sunshine -d '{\"pin\": \"1234\"}' https://localhost:47990/api/pin")
+    sunshine.succeed("curl --fail --insecure -u sunshine:sunshine -d '{\"pin\": \"1234\"}' https://localhost:47990/api/pin")
 
-    # close moonlight once pairing complete
-    moonlight.send_key("kp_enter")
+    # wait until pairing is complete
+    moonlight.wait_for_console_text("Executing request.*phrase=pairchallenge")
 
+    # hide icewm panel
+    sunshine.send_key("ctrl-alt-h")
     # put words on the sunshine screen for moonlight to see
-    sunshine.execute("gxmessage 'hello world' -center -font 'sans 75' >&2 & disown")
+    sunshine.execute("gxmessage ' ABC' -center -font 'consolas 100' -fg '#FFFFFF' -bg '#000000' -borderless -geometry '2000x2000' -buttons \"\" >&2 & disown")
 
     # connect to sunshine from moonlight and look for the words
     moonlight.execute("moonlight --video-decoder software stream sunshine 'Desktop' >&2 & disown")
-    moonlight.wait_for_text("hello world")
+    moonlight.wait_for_console_text("Dropping window event during flush")
+    moonlight.wait_for_text("ABC")
   '';
 })
