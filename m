From: "Brendan Tobolaski" <brendan@syllable.ai>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Add the dependencies for the Freeswitch module shout
Date: Tue, 22 Oct 2024 23:02:24 +0000
Message-ID: <350569.patch.1173234d0e72@nixpkgs.nixlore.dev>
In-Reply-To: <350569@nixpkgs.nixlore.dev>
References: <350569@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/350569/commits/1173234d0e72447a0f0e3c3bc9cb6aae769949b0
X-GitHub-Login: btobolaski
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/sip/freeswitch/modules.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/servers/sip/freeswitch/modules.nix b/pkgs/servers/sip/freeswitch/modules.nix
index 12d71e6d749c..21616460cc08 100644
--- a/pkgs/servers/sip/freeswitch/modules.nix
+++ b/pkgs/servers/sip/freeswitch/modules.nix
@@ -12,6 +12,9 @@
 , spandsp3
 , sofia_sip
 , libks
+, libshout
+, mpg123
+, lame
 }:
 
 let
@@ -172,7 +175,7 @@ in
     png = mk "formats/mod_png" [];
     portaudio_stream = mk "formats/mod_portaudio_stream" [];
     shell_stream = mk "formats/mod_shell_stream" [];
-    shout = mk "formats/mod_shout" [];
+    shout = mk "formats/mod_shout" [ libshout mpg123 lame lame.lib ];
     sndfile = mk "formats/mod_sndfile" [];
     ssml = mk "formats/mod_ssml" [];
     tone_stream = mk "formats/mod_tone_stream" [];
