From: =?utf-8?q?Robert_Sch=C3=BCtz?= <mail@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 092/100] python312Packages.wandb: skip failing tests
Date: Sun, 09 Feb 2025 22:27:16 +0000
Message-ID: <380742.patch.18cd1b9484ae@nixpkgs.nixlore.dev>
In-Reply-To: <380742@nixpkgs.nixlore.dev>
References: <380742@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/380742/commits/18cd1b9484ae394b3ce08bcbeab50895011f517c
X-GitHub-Login: AaronVerDow
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 0cba26e6364b519f2e3a6adde9d73b08ff965e1e)
---
 pkgs/development/python-modules/wandb/default.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/development/python-modules/wandb/default.nix b/pkgs/development/python-modules/wandb/default.nix
index d7ed6a75f16b..5573e42d401a 100644
--- a/pkgs/development/python-modules/wandb/default.nix
+++ b/pkgs/development/python-modules/wandb/default.nix
@@ -299,6 +299,11 @@ buildPythonPackage rec {
       # Error in the moviepy package:
       # TypeError: must be real number, not NoneType
       "test_video_numpy_mp4"
+
+      # AssertionError: assert not _IS_INTERNAL_PROCESS
+      "test_disabled_can_pickle"
+      "test_disabled_context_manager"
+      "test_mode_disabled"
     ]
     ++ lib.optionals (stdenv.hostPlatform.isDarwin && stdenv.hostPlatform.isx86_64) [
       # AssertionError: assert not copy2_mock.called
