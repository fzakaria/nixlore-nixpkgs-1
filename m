From: "rht" <rhtbot@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] hddfancontrol: Disable network access
Date: Mon, 22 Jan 2024 02:24:15 +0000
Message-ID: <282758.patch.cee68718db90@nixpkgs.nixlore.dev>
In-Reply-To: <282758@nixpkgs.nixlore.dev>
References: <282758@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/282758/commits/cee68718db905fb78144cba5bd07d4822881cbb3
X-GitHub-Login: rht
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/hardware/hddfancontrol.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/nixos/modules/services/hardware/hddfancontrol.nix b/nixos/modules/services/hardware/hddfancontrol.nix
index f472b5774cbf..746154e7aa17 100644
--- a/nixos/modules/services/hardware/hddfancontrol.nix
+++ b/nixos/modules/services/hardware/hddfancontrol.nix
@@ -60,6 +60,10 @@ in
       systemd.services.hddfancontrol = {
         wantedBy = [ "multi-user.target" ];
         environment.HDDFANCONTROL_ARGS = lib.escapeShellArgs args;
+        serviceConfig = {
+          # Hardening
+          PrivateNetwork = true;
+        };
       };
     }
   );
