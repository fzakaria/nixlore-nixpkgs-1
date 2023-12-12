From: "Kazutoshi Noguchi" <noguchi.kazutosi+Az0Gjft4@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/update-users-groups: don't mark previously used ids as used during uid/gid iteration
Date: Tue, 12 Dec 2023 12:34:24 +0000
Message-ID: <273758.patch.e54c78510358@nixpkgs.nixlore.dev>
In-Reply-To: <273758@nixpkgs.nixlore.dev>
References: <273758@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/273758/commits/e54c7851035813ffb27f96a89dbb155b4b0d0c59
X-GitHub-Login: ngkz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

this line broke uid/gid allocation and caused uid/gid instability when
`/var/lib/(uid|gid)-map` exist but `/etc/(passwd|group)` don't exist.
---
 nixos/modules/config/update-users-groups.pl | 1 -
 1 file changed, 1 deletion(-)

diff --git a/nixos/modules/config/update-users-groups.pl b/nixos/modules/config/update-users-groups.pl
index 7c6851473f42..69297f64157a 100644
--- a/nixos/modules/config/update-users-groups.pl
+++ b/nixos/modules/config/update-users-groups.pl
@@ -61,7 +61,6 @@ sub allocId {
             $used->{$id} = 1;
             return $id;
         }
-        $used->{$id} = 1;
         if ($up) { $id++; } else { $id--; }
     }
     die "$0: out of free UIDs or GIDs\n";
