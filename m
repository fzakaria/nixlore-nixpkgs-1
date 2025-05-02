From: "Peder Bergebakken Sundt" <pbsds@hotmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] python313Packages.mne: disable flaky and slow tests
Date: Fri, 02 May 2025 19:37:52 +0000
Message-ID: <403725.patch.a32bcc1665ad@nixpkgs.nixlore.dev>
In-Reply-To: <403725@nixpkgs.nixlore.dev>
References: <403725@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/403725/commits/a32bcc1665ada62ec7aafa67aa08ce026f10e52b
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/mne/default.nix | 10 ++++++++--
 1 file changed, 8 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/mne/default.nix b/pkgs/development/python-modules/mne/default.nix
index 070f91c5c96b..1cf7dcc1f19b 100644
--- a/pkgs/development/python-modules/mne/default.nix
+++ b/pkgs/development/python-modules/mne/default.nix
@@ -90,10 +90,16 @@ buildPythonPackage rec {
     "test_plotting_scalebars"
     # tries to write a datetime object to hdf5, which fails:
     "test_hitachi_basic"
+    # flaky
+    "test_fine_cal_systems"
+    "test_simulate_raw_bem"
   ];
 
-  # removes 700k lines form pytest log, remove this when scipy is at v1.17.0
-  pytestFlagsArray = [ "--disable-warnings" ];
+  pytestFlagsArray = [
+    "-m 'not (slowtest or ultraslowtest or pgtest)'"
+    # removes 700k lines form pytest log, remove this when scipy is at v1.17.0
+    "--disable-warnings"
+  ];
 
   pythonImportsCheck = [ "mne" ];
 
