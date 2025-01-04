From: "alfarelcynthesis" <alfarelcynthesis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: hatch
Date: Sat, 04 Jan 2025 20:10:07 +0000
Message-ID: <366359.c2571400043@nixpkgs.nixlore.dev>
In-Reply-To: <366359@nixpkgs.nixlore.dev>
References: <366359@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/366359#issuecomment-2571400043
X-GitHub-Login: alfarelcynthesis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`hatch` is still failing to build from staging on my computer (with zfs) as of `10ba47da060314479cb7c4cbb766ad5bb02fbbf3`, with the exact same test failures mentioned above for `python3.12-fs-2.4.16` (maintained by @lovek323 ).
```
=================================== FAILURES ===================================
__________________________ TestEncoding.test_listdir ___________________________

self = <tests.test_encoding.TestEncoding testMethod=test_listdir>

    def setUp(self):
        dir_path = self.dir_path = tempfile.mkdtemp()
        if six.PY2:
            with open(os.path.join(dir_path, self.TEST_FILENAME), "wb") as f:
                f.write(b"baz")
        else:
>           with open(
                os.path.join(dir_path, self.TEST_FILENAME_UNICODE), "wb"
            ) as f:
E           OSError: [Errno 84] Invalid or incomplete multibyte or wide character: '/build/tmpv6ec1jxe/foo\udcb1bar'

tests/test_encoding.py:28: OSError
____________________________ TestEncoding.test_open ____________________________

self = <tests.test_encoding.TestEncoding testMethod=test_open>

    def setUp(self):
        dir_path = self.dir_path = tempfile.mkdtemp()
        if six.PY2:
            with open(os.path.join(dir_path, self.TEST_FILENAME), "wb") as f:
                f.write(b"baz")
        else:
>           with open(
                os.path.join(dir_path, self.TEST_FILENAME_UNICODE), "wb"
            ) as f:
E           OSError: [Errno 84] Invalid or incomplete multibyte or wide character: '/build/tmpr9_7s7it/foo\udcb1bar'

tests/test_encoding.py:28: OSError
__________________________ TestEncoding.test_scandir ___________________________

self = <tests.test_encoding.TestEncoding testMethod=test_scandir>

    def setUp(self):
        dir_path = self.dir_path = tempfile.mkdtemp()
        if six.PY2:
            with open(os.path.join(dir_path, self.TEST_FILENAME), "wb") as f:
                f.write(b"baz")
        else:
>           with open(
                os.path.join(dir_path, self.TEST_FILENAME_UNICODE), "wb"
            ) as f:
E           OSError: [Errno 84] Invalid or incomplete multibyte or wide character: '/build/tmpmbmrz8vq/foo\udcb1bar'

tests/test_encoding.py:28: OSError
=============================== warnings summary ===============================
fs/__init__.py:4
  /build/fs-2.4.16/fs/__init__.py:4: DeprecationWarning: pkg_resources is deprecated as an API. See https://setuptools.pypa.io/en/latest/pkg_resources.html
    __import__("pkg_resources").declare_namespace(__name__)  # type: ignore

fs/__init__.py:4
tests/test_imports.py::TestImports::test_import_path
  /build/fs-2.4.16/fs/__init__.py:4: DeprecationWarning: Deprecated call to `pkg_resources.declare_namespace('fs')`.
  Implementing implicit namespace packages (as specified in PEP 420) is preferred to `pkg_resources.declare_namespace`. See https://setuptools.pypa.io/en/latest/references/keywords.html#keyword-namespace-packages
    __import__("pkg_resources").declare_namespace(__name__)  # type: ignore

fs/opener/__init__.py:6
  /build/fs-2.4.16/fs/opener/__init__.py:6: DeprecationWarning: Deprecated call to `pkg_resources.declare_namespace('fs.opener')`.
  Implementing implicit namespace packages (as specified in PEP 420) is preferred to `pkg_resources.declare_namespace`. See https://setuptools.pypa.io/en/latest/references/keywords.html#keyword-namespace-packages
    __import__("pkg_resources").declare_namespace(__name__)  # type: ignore

../../nix/store/bm6i6h0s60k09b9gz15jj0lfv9q9q8yl-python3.12-setuptools-75.3.0/lib/python3.12/site-packages/pkg_resources/__init__.py:2563
  /nix/store/bm6i6h0s60k09b9gz15jj0lfv9q9q8yl-python3.12-setuptools-75.3.0/lib/python3.12/site-packages/pkg_resources/__init__.py:2563: DeprecationWarning: Deprecated call to `pkg_resources.declare_namespace('fs')`.
  Implementing implicit namespace packages (as specified in PEP 420) is preferred to `pkg_resources.declare_namespace`. See https://setuptools.pypa.io/en/latest/references/keywords.html#keyword-namespace-packages
    declare_namespace(parent)

fs/base.py:75
fs/base.py:75
fs/base.py:75
fs/base.py:75
fs/base.py:75
  /build/fs-2.4.16/fs/base.py:75: DeprecationWarning: method 'settext' has been deprecated, please rename to 'writetext'
    warnings.warn(

../../nix/store/jg4wiya54y89yhsdrp1wlngln07svmgv-python3.12-pyftpdlib-1.5.10/lib/python3.12/site-packages/pyftpdlib/authorizers.py:408
  /nix/store/jg4wiya54y89yhsdrp1wlngln07svmgv-python3.12-pyftpdlib-1.5.10/lib/python3.12/site-packages/pyftpdlib/authorizers.py:408: DeprecationWarning: 'crypt' is deprecated and slated for removal in Python 3.13
    import crypt

../../nix/store/jg4wiya54y89yhsdrp1wlngln07svmgv-python3.12-pyftpdlib-1.5.10/lib/python3.12/site-packages/pyftpdlib/authorizers.py:410
  /nix/store/jg4wiya54y89yhsdrp1wlngln07svmgv-python3.12-pyftpdlib-1.5.10/lib/python3.12/site-packages/pyftpdlib/authorizers.py:410: DeprecationWarning: 'spwd' is deprecated and slated for removal in Python 3.13
    import spwd

tests/test_ftpfs.py::TestAnonFTPFS::test_appendbytes
  /nix/store/jg4wiya54y89yhsdrp1wlngln07svmgv-python3.12-pyftpdlib-1.5.10/lib/python3.12/site-packages/pyftpdlib/authorizers.py:118: RuntimeWarning: write permissions assigned to anonymous user.
    self._check_permissions(username, perm)

tests/test_ftpfs.py::TestAnonFTPFS::test_setinfo
tests/test_ftpfs.py::TestAnonFTPFS::test_settimes
tests/test_ftpfs.py::TestAnonFTPFS::test_touch
  /build/fs-2.4.16/fs/ftpfs.py:868: DeprecationWarning: datetime.datetime.utcfromtimestamp() is deprecated and scheduled for removal in a future version. Use timezone-aware objects to represent datetimes in UTC: datetime.datetime.fromtimestamp(timestamp, datetime.UTC).
    + datetime.datetime.utcfromtimestamp(mtime).strftime("%Y%m%d%H%M%S")

tests/test_wrap.py::TestWrapReadOnlySyspath::test_copy_file_if_newer
  /build/fs-2.4.16/fs/copy.py:163: DeprecationWarning: copy_file_if_newer is deprecated. Use copy_file_if instead.
    warnings.warn(

tests/test_wrap.py::TestWrapReadOnlySyspath::test_copy_fs_if_newer
  /build/fs-2.4.16/fs/copy.py:70: DeprecationWarning: copy_fs_if_newer is deprecated. Use copy_fs_if instead.
    warnings.warn(

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
FAILED tests/test_encoding.py::TestEncoding::test_listdir - OSError: [Errno 84] Invalid or incomplete multibyte or wide character: '/bu...
FAILED tests/test_encoding.py::TestEncoding::test_open - OSError: [Errno 84] Invalid or incomplete multibyte or wide character: '/bu...
FAILED tests/test_encoding.py::TestEncoding::test_scandir - OSError: [Errno 84] Invalid or incomplete multibyte or wide character: '/bu...
=== 3 failed, 2041 passed, 24 skipped, 272 deselected, 18 warnings in 19.35s ===
```
