From: =?utf-8?q?Bj=C3=B8rn_Forsman?= <bjorn.forsman@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] nixos/tests/jenkins: increase disk size to 2 GiB
Date: Mon, 09 Dec 2024 11:09:54 +0000
Message-ID: <363535.patch.d2d886077df9@nixpkgs.nixlore.dev>
In-Reply-To: <363535@nixpkgs.nixlore.dev>
References: <363535@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/363535/commits/d2d886077df92dbe7937cfa3e68f908d967f6fe6
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Or else Jenkins stops the built-in node due to lack of disk space (when
using the default 1 GiB).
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
