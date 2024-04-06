From: "Pizmovc" <pizmovc@kalu.blue>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] outline: Add localRootDir to ReadWritePaths
Date: Sat, 06 Apr 2024 15:33:45 +0000
Message-ID: <302133.patch.b7fae3195a46@nixpkgs.nixlore.dev>
In-Reply-To: <302133@nixpkgs.nixlore.dev>
References: <302133@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/302133/commits/b7fae3195a46cf822a420401593a450aff0002bf
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The service can't write to the localRootDir if its set outside of its
state directory, thus we have to manually mark it as writable.

(cherry picked from commit 4a46f0d3e86b49a2f22565994dc3bf69f039bf59)
---
 nixos/modules/services/web-apps/outline.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/nixos/modules/services/web-apps/outline.nix b/nixos/modules/services/web-apps/outline.nix
index 702755dfa2ab..09dd6f83f39a 100644
--- a/nixos/modules/services/web-apps/outline.nix
+++ b/nixos/modules/services/web-apps/outline.nix
@@ -783,6 +783,8 @@ in
         # This working directory is required to find stuff like the set of
         # onboarding files:
         WorkingDirectory = "${cfg.package}/share/outline";
+        # In case this directory is not in /var/lib/outline, it needs to be made writable explicitly
+        ReadWritePaths = [ cfg.storage.localRootDir ];
       };
     };
   };
