From: "gador" <gador@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] pgadmin: 8.1 -> 8.2, python3Packages.webauthn 1.11.1 -> 2.0.0, python3Packages.flask-security-too: fix pydantic issue
Date: Fri, 12 Jan 2024 22:19:35 +0000
Message-ID: <280556.c1890057398@nixpkgs.nixlore.dev>
In-Reply-To: <280556@nixpkgs.nixlore.dev>
References: <280556@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/280556#issuecomment-1890057398
X-GitHub-Login: gador
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure in `irrd` is due to a failure in the build dependency `python3Packages.ariadne` which seems unrelated to changes made in this PR:
```
E       AssertionError: assert <snapshottest.pytest.PyTestSnapshotTest object at 0x7fffdf81a110> == [b'Request body cannot be empty']
```
 is a recurring error.

Failure in `python312Packages.webauthn` seems to stem from a build failure of `python3.12-pydantic-1.10.13`. My guess is `pydantic_1` isn't compatible with python 3.12:
```

pydantic>         with pytest.raises(TypeError, match=message):
pydantic> >           Foobar()
pydantic> E           TypeError: Can't instantiate abstract class Foobar without an implementation for abstract method 'get_secret_value'
pydantic>
pydantic> tests/test_types.py:2719: TypeError
pydantic>
pydantic> During handling of the above exception, another exception occurred:
pydantic>
pydantic>     def test_secretfield():
pydantic>         class Foobar(SecretField):
pydantic>             ...
pydantic>
pydantic>         message = "Can't instantiate abstract class Foobar with abstract methods? get_secret_value"
pydantic>
pydantic> >       with pytest.raises(TypeError, match=message):
pydantic> E       AssertionError: Regex pattern did not match.
pydantic> E        Regex: "Can't instantiate abstract class Foobar with abstract methods? get_secret_value"
pydantic> E        Input: "Can't instantiate abstract class Foobar without an implementation for abstract method 'get_secret_value'"
```are the last two of four test failures.
