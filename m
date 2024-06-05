From: "afh" <afh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312Packages.freezegun: refactor
Date: Wed, 05 Jun 2024 19:30:45 +0000
Message-ID: <313818.c2150806489@nixpkgs.nixlore.dev>
In-Reply-To: <313818@nixpkgs.nixlore.dev>
References: <313818@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/313818#issuecomment-2150806489
X-GitHub-Login: afh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

While working on #289690 and trying to build the changes proposed that PR locally I noticed a build failure with freezegun on `aarch64-darwin` and wondered whether the [use of `/tmp/foo` in the tests](https://github.com/spulec/freezegun/blob/3f9fac4852447cec9cbd8bcadc5227e7b383fbab/tests/test_sqlite3.py#L8) could be problematic?

```
  =================================== FAILURES ===================================
  __________________________ test_fake_datetime_select ___________________________

      @freeze_time("2013-01-01")
      def test_fake_datetime_select():
  >       db = sqlite3.connect("/tmp/foo")
  E       sqlite3.OperationalError: unable to open database file

  tests/test_sqlite3.py:8: OperationalError
  ____________________________ test_fake_date_select _____________________________

      @freeze_time("2013-01-01")
      def test_fake_date_select():
  >       db = sqlite3.connect("/tmp/foo")
  E       sqlite3.OperationalError: unable to open database file

  tests/test_sqlite3.py:14: OperationalError
  =========================== short test summary info ============================
  FAILED tests/test_sqlite3.py::test_fake_datetime_select - sqlite3.OperationalError: unable to op
  en database file
  FAILED tests/test_sqlite3.py::test_fake_date_select - sqlite3.OperationalError: unable to open d  atabase file
  =================== 2 failed, 121 passed, 4 skipped in 2.15s ===================
  /nix/store/4446mff4c33dfqgvs50nb2z5yvdd8wbd-bootstrap-stage3-stdenv-darwin/setup: line 1589: pop  _var_context: head of shell_variables not a function context
```
