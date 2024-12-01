From: "Lorenz Leutgeb" <lorenz.leutgeb@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/java: No bashisms in `environment.shellInit` script
Date: Sun, 01 Dec 2024 01:23:43 +0000
Message-ID: <360634.patch.d73d74b3eb9c@nixpkgs.nixlore.dev>
In-Reply-To: <360634@nixpkgs.nixlore.dev>
References: <360634@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/360634/commits/d73d74b3eb9c62674275fc7f4ccb4f29c74a9f7c
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Running dash (the lightweight Debian Almquist shell) results in

```
source: not found
```

For this line which ends up in `/etc/profile`. Let's use `.` instead, according to [the Ubuntu wiki](https://wiki.ubuntu.com/DashAsBinSh#source) and [`checkbashisms`](https://sourceforge.net/projects/checkbaskisms/):

```
possible bashism in /etc/profile line [...] (should be '.', not 'source'):
test -e /nix/store/[...]/nix-support/setup-hook && source /nix/store/[...]/nix-support/setup-hook
```

(cherry picked from commit 9692e2e81987410ed51af3b7733d1f1bbabc31bd)
---
 nixos/modules/programs/java.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/programs/java.nix b/nixos/modules/programs/java.nix
index 784add809682..33809355d0bf 100644
--- a/nixos/modules/programs/java.nix
+++ b/nixos/modules/programs/java.nix
@@ -64,7 +64,7 @@ in
     environment.systemPackages = [ cfg.package ];
 
     environment.shellInit = ''
-      test -e ${cfg.package}/nix-support/setup-hook && source ${cfg.package}/nix-support/setup-hook
+      test -e ${cfg.package}/nix-support/setup-hook && . ${cfg.package}/nix-support/setup-hook
     '';
 
   };
