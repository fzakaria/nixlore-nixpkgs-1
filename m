From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] postgresql_18: init at 18beta1
Date: Mon, 07 Jul 2025 10:15:10 +0000
Message-ID: <411958.c3044327905@nixpkgs.nixlore.dev>
In-Reply-To: <411958@nixpkgs.nixlore.dev>
References: <411958@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/411958#issuecomment-3044327905
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This has broken the maintainer script for updating packages:
```
6cdfc25ae47ecc37f8d96c839e384a67e64f44e8 is the first bad commit
commit 6cdfc25ae47ecc37f8d96c839e384a67e64f44e8 (HEAD)
Author: Kamil Monicz <kamil@monicz.dev>
Date:   Thu May 29 03:57:18 2025 +0000

    postgresql_18: init at 18beta1

 pkgs/servers/sql/postgresql/18.nix      | 11 +++++++++++
 pkgs/servers/sql/postgresql/default.nix |  1 +
 pkgs/top-level/all-packages.nix         |  3 +++
 3 files changed, 15 insertions(+)
 create mode 100644 pkgs/servers/sql/postgresql/18.nix
 ```
```
$ nix-shell maintainers/scripts/update.nix --argstr maintainer grimmauld
error:
       … while evaluating 'strict' to select 'drvPath' on it
         at /builtin/derivation.nix:1:552:
       … while calling the 'derivationStrict' builtin
         at /builtin/derivation.nix:1:208:
       (stack trace truncated; use '--show-trace' to show the full trace)

       error: pg_safeupdate: version specification for pg 18beta1 missing.
```
Full trace in the attached log.
[update_log.txt](https://github.com/user-attachments/files/21100508/update_log.txt)
