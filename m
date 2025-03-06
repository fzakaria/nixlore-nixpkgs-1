From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] hydrus: 609 -> 612, move to by-name, fix on darwin
Date: Thu, 06 Mar 2025 16:45:02 +0000
Message-ID: <387547.c2704383299@nixpkgs.nixlore.dev>
In-Reply-To: <387547@nixpkgs.nixlore.dev>
References: <387547@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/387547#issuecomment-2704383299
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`hydrus` now fails on `aarch64-linux`, while it works fine on `master`:

```
Executing pythonRemoveTestsDir
Finished executing pythonRemoveTestsDir
Running phase: installCheckPhase
test_client_api (hydrus.test.TestClientAPI.TestClientAPI.test_client_api) ... ERROR

======================================================================
ERROR: test_client_api (hydrus.test.TestClientAPI.TestClientAPI.test_client_api)
----------------------------------------------------------------------
Traceback (most recent call last):
  File "/nix/store/z14v055qp4wag7jvl1flss14l5537yw2-hydrus-612/lib/python3.12/site-packages/hydrus/test/TestClientAPI.py", line 7586, in test_client_api
    self._test_add_files_migrate_files( connection, set_up_permissions )
  File "/nix/store/z14v055qp4wag7jvl1flss14l5537yw2-hydrus-612/lib/python3.12/site-packages/hydrus/test/TestClientAPI.py", line 1214, in _test_add_files_migrate_files
    [ ( ( content_update_package, ), kwargs ) ] = TG.test_controller.GetWrite( 'content_updates' )
    ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
ValueError: not enough values to unpack (expected 1, got 0)

----------------------------------------------------------------------
Ran 1 test in 1.751s

FAILED (errors=1)
This was version 609
Fontconfig error: Cannot load default config file: No such file: (null)
```

I bisected the failure to https://github.com/hydrusnetwork/hydrus/commit/89383614cfb135622a62b0d56999e425cfe366f9 but that doesn't make any sense.
