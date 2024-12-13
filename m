From: =?utf-8?q?Bj=C3=B8rn_Forsman?= <bjorn.forsman@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/tests/jenkins: increase disk size to 2 GiB
Date: Fri, 13 Dec 2024 15:20:06 +0000
Message-ID: <364948.patch.0bcbd210c755@nixpkgs.nixlore.dev>
In-Reply-To: <364948@nixpkgs.nixlore.dev>
References: <364948@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/364948/commits/0bcbd210c7559629598ddec747cf7d6e577e7808
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Or else Jenkins stops the built-in node due to lack of disk space (when
using the default 1 GiB).

(cherry picked from commit 5843a13d3897708caa0bce8b9a0e59529b442f02)
---
 nixos/tests/jenkins.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/nixos/tests/jenkins.nix b/nixos/tests/jenkins.nix
index d7394c866c14..35762652778b 100644
--- a/nixos/tests/jenkins.nix
+++ b/nixos/tests/jenkins.nix
@@ -60,6 +60,11 @@ import ./make-test-python.nix ({ pkgs, ...} : {
         users.users.jenkins.extraGroups = [ "users" ];
 
         systemd.services.jenkins.serviceConfig.TimeoutStartSec = "6min";
+
+        # Increase disk space to prevent this issue:
+        #
+        # WARNING h.n.DiskSpaceMonitorDescriptor#markNodeOfflineOrOnline: Making Built-In Node offline temporarily due to the lack of disk space
+        virtualisation.diskSize = 2 * 1024;
       };
 
     slave =
