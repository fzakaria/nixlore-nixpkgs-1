From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] duckdb: 1.2.2 -> 1.3.2
Date: Sat, 28 Jun 2025 18:34:51 +0000
Message-ID: <409698.c3015975772@nixpkgs.nixlore.dev>
In-Reply-To: <409698@nixpkgs.nixlore.dev>
References: <409698@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/409698#issuecomment-3015975772
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @GaetanLepage do we have any indication of which test failed on aarch64-linux?

```
[3551/3788] (93%): test/issues/general/test_17757.test                          =====================================================================>
Wrong row count in query! (test/issues/general/test_17757.test:25)!
Expected 0 rows, but got 2 rows
================================================================================
SELECT
  id,
  ARRAY_AGG(child_id) FILTER ( child_id != id )
   AS child_ids
FROM id_mapping
GROUP BY id
HAVING LENGTH(child_ids) != 3;
================================================================================
Expected result:
================================================================================
================================================================================
Actual result:
================================================================================
id      child_ids
HUGEINT HUGEINT[]
[ Rows: 2]
677     [20677, 30677]
682     [10682, 20682]



~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
unittest is a Catch v2.13.7 host application.
Run with -? for options

-------------------------------------------------------------------------------
test/issues/general/test_17757.test
-------------------------------------------------------------------------------
/build/source/test/sqlite/test_sqllogictest.cpp:215
...............................................................................

test/issues/general/test_17757.test:25: FAILED:
explicitly with message:
  0
```
