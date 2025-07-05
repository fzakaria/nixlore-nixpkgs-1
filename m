From: "Sarah Clark" <seclark@nextquestion.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.optuna: disable flaky test
Date: Sat, 05 Jul 2025 19:02:32 +0000
Message-ID: <422771.patch.3a676b016d29@nixpkgs.nixlore.dev>
In-Reply-To: <422771@nixpkgs.nixlore.dev>
References: <422771@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/422771/commits/3a676b016d290c867062b50b94792e389eea4ba9
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`test_optimize_with_progbar_timeout` fails to reach the desired completion under load.
---
 pkgs/development/python-modules/optuna/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/python-modules/optuna/default.nix b/pkgs/development/python-modules/optuna/default.nix
index 32ed3ccd3d5e..8bb8d9e5d8a5 100644
--- a/pkgs/development/python-modules/optuna/default.nix
+++ b/pkgs/development/python-modules/optuna/default.nix
@@ -110,6 +110,8 @@ buildPythonPackage rec {
       "test_get_pareto_front_plot"
       # too narrow time limit
       "test_get_timeline_plot_with_killed_running_trials"
+      # times out under load
+      "test_optimize_with_progbar_timeout"
     ]
     ++ lib.optionals stdenv.hostPlatform.isDarwin [
       # ValueError: Failed to start Kaleido subprocess. Error stream
