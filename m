From: "Benjamin Sparks" <b.sparks@alugha.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/8] nltk-data: skip fixupPhase to avoid needless patching attempts
Date: Wed, 21 May 2025 16:55:59 +0000
Message-ID: <409482.patch.03639c657aba@nixpkgs.nixlore.dev>
In-Reply-To: <409482@nixpkgs.nixlore.dev>
References: <409482@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/409482/commits/03639c657abaf39b7288dba212cd2ec8eb062626
X-GitHub-Login: bengsparks
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There are no scripts in the `package` folder, only datasets, models, etc.
---
 pkgs/tools/text/nltk-data/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/tools/text/nltk-data/default.nix b/pkgs/tools/text/nltk-data/default.nix
index bdb1ad9af6de..b3e66f7fe4a7 100644
--- a/pkgs/tools/text/nltk-data/default.nix
+++ b/pkgs/tools/text/nltk-data/default.nix
@@ -10,6 +10,7 @@ let
     version = "0-unstable-2024-07-29";
     nativeBuildInputs = [ unzip ];
     dontBuild = true;
+    dontFixup = true;
     meta = with lib; {
       description = "NLTK Data";
       homepage = "https://github.com/nltk/nltk_data";
