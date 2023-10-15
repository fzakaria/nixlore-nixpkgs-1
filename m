From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] espeak-ng: disable mbrola by default because it is very big
Date: Sun, 15 Oct 2023 21:18:39 +0000
Message-ID: <261281.patch.e303d319aeb1@nixpkgs.nixlore.dev>
In-Reply-To: <261281@nixpkgs.nixlore.dev>
References: <261281@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/261281/commits/e303d319aeb1fc1571afeedff0c17e3445de7711
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/audio/espeak-ng/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/audio/espeak-ng/default.nix b/pkgs/applications/audio/espeak-ng/default.nix
index 5e62399c8a48..a8941efa6eb0 100644
--- a/pkgs/applications/audio/espeak-ng/default.nix
+++ b/pkgs/applications/audio/espeak-ng/default.nix
@@ -9,7 +9,7 @@
 , ronn
 , substituteAll
 , buildPackages
-, mbrolaSupport ? true
+, mbrolaSupport ? false # adds almost 700MB to closure size but has better voice quality
 , mbrola
 , pcaudiolibSupport ? true
 , pcaudiolib
