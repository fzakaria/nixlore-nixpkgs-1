From: "Sergei Trofimovich" <slyich@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 043/100] nixos/postgresql: fix documentation markdown
Date: Wed, 04 Sep 2024 20:57:13 +0000
Message-ID: <339622.patch.f3ece34945e1@nixpkgs.nixlore.dev>
In-Reply-To: <339622@nixpkgs.nixlore.dev>
References: <339622@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/339622/commits/f3ece34945e145358cd8c2604b37fb683393f510
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Without the change the doc build fails as:

    $ nix build -f nixos config.system.build.manual.manualHTML -L
    ...
    nixos-manual-html> RuntimeError: heading in line 366 does not have an id
---
 nixos/modules/services/databases/postgresql.md | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/services/databases/postgresql.md b/nixos/modules/services/databases/postgresql.md
index 4de0ca9d2e90..77c87e3f063b 100644
--- a/nixos/modules/services/databases/postgresql.md
+++ b/nixos/modules/services/databases/postgresql.md
@@ -363,6 +363,6 @@ postgresql.withJIT.pname
 
 evaluates to `"foobar"`.
 
-## Notable differences to upstream
+## Notable differences to upstream {#module-services-postgres-upstream-deviation}
 
 - To avoid circular dependencies between default and -dev outputs, the output of the `pg_config` system view has been removed.
