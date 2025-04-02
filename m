From: "Heitor Augusto" <44377258+HeitorAugustoLN@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] cosmic-ext-extra-sessions.sway: add cosmic-ext-sway-daemon
Date: Wed, 02 Apr 2025 22:47:57 +0000
Message-ID: <395615.patch.3ec89bbf74ff@nixpkgs.nixlore.dev>
In-Reply-To: <395615@nixpkgs.nixlore.dev>
References: <395615@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/395615/commits/3ec89bbf74ffa8ca159f18e8ad5159c6ab194fc2
X-GitHub-Login: HeitorAugustoLN
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/co/cosmic-ext-extra-sessions/package.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/co/cosmic-ext-extra-sessions/package.nix b/pkgs/by-name/co/cosmic-ext-extra-sessions/package.nix
index 617a285e7eb2..f22e7d8659bd 100644
--- a/pkgs/by-name/co/cosmic-ext-extra-sessions/package.nix
+++ b/pkgs/by-name/co/cosmic-ext-extra-sessions/package.nix
@@ -4,6 +4,7 @@
   fetchFromGitHub,
   symlinkJoin,
   cosmic-ext-alternative-startup,
+  cosmic-ext-sway-daemon,
   cosmic-session,
   dbus,
   nix-update-script,
@@ -46,7 +47,8 @@ let
               --replace-fail "/etc/sway/config-cosmic" "${placeholder "out"}/etc/sway/config-cosmic"
 
           substituteInPlace ${name}/config-cosmic \
-            --replace-fail '/usr/bin/cosmic-ext-alternative-startup' '${lib.getExe cosmic-ext-alternative-startup}'
+            --replace-fail "/usr/bin/cosmic-ext-alternative-startup" "${lib.getExe cosmic-ext-alternative-startup}" \
+            --replace-fail "/usr/bin/cosmic-ext-sway-daemon" "${lib.getExe cosmic-ext-sway-daemon}"
         ''}
       '';
 
