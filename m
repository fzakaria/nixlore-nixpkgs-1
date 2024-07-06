From: "Jan Tojnar" <jtojnar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/7] mbrola-voices: Move voices to mbrola directory
Date: Sat, 06 Jul 2024 21:45:33 +0000
Message-ID: <325124.patch.82346045c506@nixpkgs.nixlore.dev>
In-Reply-To: <325124@nixpkgs.nixlore.dev>
References: <325124@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/325124/commits/82346045c506c62711edca05c5f2cc649852c5e1
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Upstream espeak-ng expects one of the following paths:

 - $data_dir/mbrola/$lang
 - $data_dir/mbrola/$lang/$lang
 - $data_dir/mbrola/voices/$lang

The previously used `$data_dir/mbrola/voices/$lang/$lang` is not supported.
Let’s change the installation path to the second one, so that espeak-ng can still find mbrola voices once we drop our patch.
speechd also expects one of the the paths above.
---
 pkgs/applications/audio/espeak-ng/mbrola.patch | 2 +-
 pkgs/by-name/mb/mbrola-voices/package.nix      | 6 +++---
 2 files changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/applications/audio/espeak-ng/mbrola.patch b/pkgs/applications/audio/espeak-ng/mbrola.patch
index 2f6c61cca4ef..c88c814b791c 100644
--- a/pkgs/applications/audio/espeak-ng/mbrola.patch
+++ b/pkgs/applications/audio/espeak-ng/mbrola.patch
@@ -16,7 +16,7 @@
  		return ENS_MBROLA_NOT_FOUND;
  
 -	sprintf(path, "%s/mbrola/%s", path_home, mbrola_voice);
-+	sprintf(path, "@mbrola@/share/mbrola/voices/%s/%s", mbrola_voice, mbrola_voice);
++	sprintf(path, "@mbrola@/share/mbrola/%s/%s", mbrola_voice, mbrola_voice);
  #ifdef PLATFORM_POSIX
  	// if not found, then also look in
  	//   usr/share/mbrola/xx, /usr/share/mbrola/xx/xx, /usr/share/mbrola/voices/xx
diff --git a/pkgs/by-name/mb/mbrola-voices/package.nix b/pkgs/by-name/mb/mbrola-voices/package.nix
index bcc643401477..77adecc1c20a 100644
--- a/pkgs/by-name/mb/mbrola-voices/package.nix
+++ b/pkgs/by-name/mb/mbrola-voices/package.nix
@@ -8,11 +8,11 @@ fetchFromGitHub {
   owner = "numediart";
   repo = "MBROLA-voices";
   rev = "fe05a0ccef6a941207fd6aaad0b31294a1f93a51";
-  hash = "sha256-vtPHGC/CoyZeWkKcCydY3GDaccOx3jDGposJodhiL3Y=";
+  hash = "sha256-oB5evHdC+0hUbZ1Vw5tB/42MsFcF3RujITeiVKIFStI=";
 
   postFetch = ''
-    mkdir -p "$out/share/"{mbrola,doc/mbrola-voices}
-    mv "$out/data" "$out/share/mbrola/voices"
+    mkdir -p "$out/share/doc/mbrola-voices"
+    mv "$out/data" "$out/share/mbrola"
     mv "$out/"{LICENSE.md,README.md} "$out/share/doc/mbrola-voices"
   '';
 
