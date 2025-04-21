From: "Leona Maroni" <dev@leona.is>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] nixos/gitlab: convert gitlab-registry-cert.service to oneshot
Date: Mon, 21 Apr 2025 16:39:50 +0000
Message-ID: <400556.patch.aa8a695c9608@nixpkgs.nixlore.dev>
In-Reply-To: <400556@nixpkgs.nixlore.dev>
References: <400556@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/400556/commits/aa8a695c96082551ac402cb875c875c366bc3639
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

docker-registry.service has a `After` dependency on gitlab-registry-cert.
On the first start, docker-registry.service fails to start as it already
runs when gitlab-registry-cert.service starts up, and not when it finished.

(cherry picked from commit 50fc446be16901047ac0efd55fdc77a287845ed5)
---
 nixos/modules/services/misc/gitlab.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/nixos/modules/services/misc/gitlab.nix b/nixos/modules/services/misc/gitlab.nix
index 32ea7245923d..103308c09fb7 100644
--- a/nixos/modules/services/misc/gitlab.nix
+++ b/nixos/modules/services/misc/gitlab.nix
@@ -1302,6 +1302,7 @@ in
         ConditionPathExists = "!${cfg.registry.certFile}";
       };
       serviceConfig = {
+        Type = "oneshot";
         Slice = "system-gitlab.slice";
       };
     };
