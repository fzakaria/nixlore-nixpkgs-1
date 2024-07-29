From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312Packages.pprintpp: drop nose dependency
Date: Mon, 29 Jul 2024 12:36:33 +0000
Message-ID: <330705.c2255817717@nixpkgs.nixlore.dev>
In-Reply-To: <330705@nixpkgs.nixlore.dev>
References: <330705@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/330705#issuecomment-2255817717
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> That seems okay? `xfailed` tests are meant to fail. Can you share the build log?

Woops I think the important part is this:
```
=============================== warnings summary ===============================
../../nix/store/xkdqvv523lvzaxkqy4rn1y60yflax19m-python3.11-nose-1.3.7/lib/python3.11/site-packages/nose/plugins/manager.py:418
  /nix/store/xkdqvv523lvzaxkqy4rn1y60yflax19m-python3.11-nose-1.3.7/lib/python3.11/site-packages/nose/plugins/manager.py:418: DeprecationWarning: pkg_resources is deprecated as an API. See https://setuptools.pypa.io/en/latest/pkg_resources.html
    import pkg_resources

../../nix/store/xkdqvv523lvzaxkqy4rn1y60yflax19m-python3.11-nose-1.3.7/lib/python3.11/site-packages/nose/importer.py:12
  /nix/store/xkdqvv523lvzaxkqy4rn1y60yflax19m-python3.11-nose-1.3.7/lib/python3.11/site-packages/nose/importer.py:12: DeprecationWarning: the imp module is deprecated in favour of importlib and slated for removal in Python 3.12; see the module's documentation for alternative uses
    from imp import find_module, load_module, acquire_lock, release_lock

test.py:81
  test.py:81: PytestCollectionWarning: yield tests were removed in pytest 4.0 - test_unicode will be ignored
    @parameterized([

test.py:92
  test.py:92: PytestCollectionWarning: yield tests were removed in pytest 4.0 - test_back_and_forth will be ignored
    @parameterized([

test.py:139
  test.py:139: PytestCollectionWarning: yield tests were removed in pytest 4.0 - test_expected_input will be ignored
    @parameterized([

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
```
