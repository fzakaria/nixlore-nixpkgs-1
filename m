From: "tksldk" <sania.shaikh@ny.email.gs.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] espeak: apply patch to remove chromium extension
Date: Tue, 26 Mar 2024 12:57:30 +0000
Message-ID: <299180.patch.c7e65316975c@nixpkgs.nixlore.dev>
In-Reply-To: <299180@nixpkgs.nixlore.dev>
References: <299180@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/299180/commits/c7e65316975cf27de4b169d81dfba1b585761aac
X-GitHub-Login: tksldk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixes: https://github.com/espeak-ng/espeak-ng/issues/1867

Removes backdoor php file identified by Anti-Virus as severe threat
---
 pkgs/applications/audio/espeak-ng/default.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/applications/audio/espeak-ng/default.nix b/pkgs/applications/audio/espeak-ng/default.nix
index f0aebf4e4a32..f644481b6c4a 100644
--- a/pkgs/applications/audio/espeak-ng/default.nix
+++ b/pkgs/applications/audio/espeak-ng/default.nix
@@ -40,6 +40,10 @@ stdenv.mkDerivation rec {
       url = "https://github.com/espeak-ng/espeak-ng/commit/497c6217d696c1190c3e8b992ff7b9110eb3bedd.patch";
       hash = "sha256-KfzqnRyQfz6nuMKnsHoUzb9rn9h/Pg54mupW1Cr+Zx0=";
     })
+    (fetchpatch {
+      url = "https://github.com/espeak-ng/espeak-ng/commit/b7ebfedadced920daa8abf44bf8e6ff8797fa705.patch";
+      hash = "0djnij1v7nidhflqa9rlgzka88swk69zyywqbkmk6hczhd1y0yk2";
+    })
   ] ++ lib.optionals mbrolaSupport [
     # Hardcode correct mbrola paths.
     (substituteAll {
