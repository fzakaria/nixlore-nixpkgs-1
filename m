From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] postgresqlPackages.omnigres: init at 0-unstable-2025-05-16
Date: Tue, 20 May 2025 06:11:57 +0000
Message-ID: <404027.c2893080464@nixpkgs.nixlore.dev>
In-Reply-To: <404027@nixpkgs.nixlore.dev>
References: <404027@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/404027#issuecomment-2893080464
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 404027 --package postgresql14Packages.omnigres.tests --package postgresql16Packages.omnigres.tests --package postgresqlPackages.omnigres.tests --package postgresql15Packages.omnigres.tests --package postgresql13Packages.omnigres.tests`

---
### `x86_64-linux`

  :x: 1 package failed to build:

- postgresql13Packages.omnigres.tests.extension

  :white_check_mark: 4 packages built:

- postgresql14Packages.omnigres.tests.extension
- postgresql15Packages.omnigres.tests.extension
- postgresql16Packages.omnigres.tests.extension
- postgresqlPackages.omnigres.tests.extension

---

Test failure for PG13 is:
```
CREATE EXTENSION omni_id;
CREATE EXTENSION
SELECT identity_type('user_id');
2025-05-20 06:10:00.988 UTC [55] ERROR:  syntax error at or near "return" at character 85
2025-05-20 06:10:00.988 UTC [55] QUERY:  create function user_id(value int8) returns user_id  immutable strict parallel safe return value::public.user_id
2025-05-20 06:10:00.988 UTC [55] CONTEXT:  PL/pgSQL function identity_type(name,regtype,text,boolean,bigint,bigint,bigint,bigint,boolean,text,boolean,name,regp>
2025-05-20 06:10:00.988 UTC [55] STATEMENT:  SELECT identity_type('user_id');
psql:/build/.attr-1zahchz786hvby68kl3vmvah1rsw0d0ia4g24b3mi9y848rcbisf:4: ERROR:  syntax error at or near "return"
LINE 1: ...) returns user_id  immutable strict parallel safe return val...
                                                             ^
QUERY:  create function user_id(value int8) returns user_id  immutable strict parallel safe return value::public.user_id
CONTEXT:  PL/pgSQL function identity_type(name,regtype,text,boolean,bigint,bigint,bigint,bigint,boolean,text,boolean,name,regprocedure) line 184 at EXECUTE
stopping postgresql
```
Seems like the syntax is used is not supported by PG13.

Can you please mark this extension as broken for this version?
