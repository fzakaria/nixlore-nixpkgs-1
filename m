From: "D3vil0p3r" <D3vil0p3r@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] python3.pkgs.pysqlite3: init at 0.5.2
Date: Tue, 02 Jan 2024 19:58:32 +0000
Message-ID: <278003.rc1439774070@nixpkgs.nixlore.dev>
In-Reply-To: <278003.rc1439079637@nixpkgs.nixlore.dev>
References: <278003@nixpkgs.nixlore.dev> <278003.rc1439079637@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/278003#discussion_r1439774070
X-GitHub-Login: D3vil0p3r
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pysqlite3/default.nix b/pkgs/development/python-modules/pysqlite3/default.nix
> @@ -0,0 +1,34 @@
> [...]
> +  buildInputs = [
> +    sqlite
> +  ];
> +
> +  postInstall = ''
> +    rm -rf $out/${python.sitePackages}/tests
> +  '';
> +

> I don't think so. https://github.com/coleifer/pysqlite3/tree/master/test looks like it contains bunch of tests.

By reading build instructions of pysqlite3 in their README, it needs to be copied `sqlite3.c` and `sqlite3.h`. I did that and indeed, during the building, I get the message:
```sh
Executing setuptoolsBuildPhase
running build_ext
Builds a C extension linking against libsqlite3 library
building 'pysqlite3._sqlite3' extension
...
```
with no error, and then, when it runs the test, we get our infamous error:
```sh
Executing pythonImportsCheckPhase
Check whether the following modules can be imported: pysqlite3
unittestCheckPhase
Executing unittestCheckPhase
E
======================================================================
ERROR: pysqlite3 (unittest.loader._FailedTest.pysqlite3)
----------------------------------------------------------------------
ImportError: Failed to import test module: pysqlite3
Traceback (most recent call last):
  File "/nix/store/qp5zys77biz7imbk6yy85q5pdv7qk84j-python3-3.11.6/lib/python3.11/unittest/loader.py", line 452, in _find_test_path
    package = self._get_module_from_name(name)
              ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File "/nix/store/qp5zys77biz7imbk6yy85q5pdv7qk84j-python3-3.11.6/lib/python3.11/unittest/loader.py", line 362, in _get_module_from_name
    __import__(name)
  File "/build/source/pysqlite3/__init__.py", line 23, in <module>
    from pysqlite3.dbapi2 import *
  File "/build/source/pysqlite3/dbapi2.py", line 28, in <module>
    from pysqlite3._sqlite3 import *
ModuleNotFoundError: No module named 'pysqlite3._sqlite3'


----------------------------------------------------------------------
Ran 1 test in 0.000s
```
So I start to think that maybe we need to use an environment variable to be set or something similar because during the test, the unittest does not know where to take the modules to import?
