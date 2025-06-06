From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] snapcraft: pin Python 3.12
Date: Fri, 06 Jun 2025 10:48:07 +0000
Message-ID: <414493@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/414493
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Snapcraft uses paths as context manager here: https://github.com/canonical/snapcraft/blob/8.9.2/snapcraft/providers.py#L115-L117
This functionality was removed in Python 3.13.

Did not find an upstream issue about this.

staging-next currently defaults to Python 3.13.

On Python 3.12, the tests print:
```
tests/unit/test_providers.py::test_capture_logs_from_instance
  /build/source/snapcraft/providers.py:115: DeprecationWarning: pathlib.Path.__enter__() is deprecated and scheduled for removal in Python 3.13; Path objects as a context manager is a no-op
    with instance.temporarily_pull_file(
```

## Things done

- Built on platform(s)
  - [x] x86_64-linux
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/414493
base-commit: 8b4e41e5e8c6589fe3511980ae0be7ec111b674f
