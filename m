From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libarchive: 3.7.4 -> 3.7.6
Date: Mon, 14 Oct 2024 16:39:05 +0000
Message-ID: <341705.c2411752512@nixpkgs.nixlore.dev>
In-Reply-To: <341705@nixpkgs.nixlore.dev>
References: <341705@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/341705#issuecomment-2411752512
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Bisect says 3cd51572e3de79080e6ab7da2f6bafd66681f5e5 `libarchive: 3.7.4 -> 3.7.6` broke `python3Packages.libarchive-c` tests in `staging` as:
```
$ nix build --no-link -f. python3Packages.libarchive-c -L
...
python3.12-libarchive-c> =================================== FAILURES ===================================
python3.12-libarchive-c> _________________ test_check_archiveentry_using_python_testtar _________________
python3.12-libarchive-c>     def test_check_archiveentry_using_python_testtar():
python3.12-libarchive-c> >       check_entries(join(data_dir, 'testtar.tar'))
python3.12-libarchive-c> tests/test_entry.py:67:
python3.12-libarchive-c> _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _
python3.12-libarchive-c> tests/test_entry.py:95: in check_entries
python3.12-libarchive-c>     actual = list(get_entries(test_file))
python3.12-libarchive-c> tests/__init__.py:47: in get_entries
python3.12-libarchive-c>     for entry in arch:
python3.12-libarchive-c> libarchive/read.py:27: in __iter__
python3.12-libarchive-c>     r = read_next_header2(archive_p, entry._entry_p)
python3.12-libarchive-c> _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _
python3.12-libarchive-c> retcode = -10, func = <_FuncPtr object at 0x7fffe881bf50>
python3.12-libarchive-c> args = (10179344, 10607424)
python3.12-libarchive-c>     def check_int(retcode, func, args):
python3.12-libarchive-c>         if retcode >= 0:
python3.12-libarchive-c>             return retcode
python3.12-libarchive-c>         elif retcode == ARCHIVE_WARN:
python3.12-libarchive-c>             logger.warning(_error_string(args[0]))
python3.12-libarchive-c>             return retcode
python3.12-libarchive-c>         else:
python3.12-libarchive-c> >           raise archive_error(args[0], retcode)
python3.12-libarchive-c> E           libarchive.exception.ArchiveError: Damaged tar archive (errno=22, retcode=-10, archive_p=10179344)
python3.12-libarchive-c> libarchive/ffi.py:98: ArchiveError
python3.12-libarchive-c> =========================== short test summary info ============================
python3.12-libarchive-c> FAILED tests/test_entry.py::test_check_archiveentry_using_python_testtar - libarchive.exception.ArchiveError: Damaged tar archive (errno=22, retcode=-...
python3.12-libarchive-c> ========================= 1 failed, 35 passed in 0.32s =========================
```
