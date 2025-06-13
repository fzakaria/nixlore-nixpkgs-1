From: "sarahec" <sarahec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] duckdb: 1.2.2 -> 1.3.2
Date: Fri, 13 Jun 2025 18:19:17 +0000
Message-ID: <409698.c2971190106@nixpkgs.nixlore.dev>
In-Reply-To: <409698@nixpkgs.nixlore.dev>
References: <409698@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/409698#issuecomment-2971190106
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### `duckdb` test failures on x86_64-linux

These should be disabled. 

UPDATE: I have confirmed that disabling these two tests is all you need to do.

```sh
Query failed, but error message did not match expected error message: Failed to download extension (test/sql/secrets/create_secret_persistence_no_client_context.test:25)!
================================================================================
INSTALL bogus FROM 'http://not.existent';
Actual result:
================================================================================
IO Error: Input is not a GZIP stream


~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
unittest is a Catch v2.13.7 host application.
Run with -? for options

-------------------------------------------------------------------------------
test/sql/secrets/create_secret_persistence_no_client_context.test
-------------------------------------------------------------------------------
/tmp/nix-build-duckdb-1.3.0.drv-0/source/test/sqlite/test_sqllogictest.cpp:215
...............................................................................

test/sql/secrets/create_secret_persistence_no_client_context.test:25: FAILED:
explicitly with message:
  0

[2575/3782] (68%): test/sql/extensions/allowed_directories_install.test         ================================================================================
Query failed, but error message did not match expected error message: Failed to download extension (test/sql/extensions/allowed_directories_install.test:15)!
================================================================================
INSTALL bogus FROM 'http://not.existent';
Actual result:
================================================================================
IO Error: Input is not a GZIP stream

-------------------------------------------------------------------------------
test/sql/extensions/allowed_directories_install.test
-------------------------------------------------------------------------------
/tmp/nix-build-duckdb-1.3.0.drv-0/source/test/sqlite/test_sqllogictest.cpp:215
...............................................................................

test/sql/extensions/allowed_directories_install.test:15: FAILED:
explicitly with message:
  0

[3782/3782] (100%): test/sql/parser/values_list_without_brackets.test           
===============================================================================
test cases:   3782 |   3780 passed | 2 failed | 66 skipped
assertions: 397650 | 397648 passed | 2 failed | 66 skipped
```
