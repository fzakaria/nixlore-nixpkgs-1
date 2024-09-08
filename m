From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python312: 3.12.5 -> 3.12.6; python311: 3.11.9 -> 3.11.10
Date: Sun, 08 Sep 2024 18:45:29 +0000
Message-ID: <340252.c2336784932@nixpkgs.nixlore.dev>
In-Reply-To: <340252@nixpkgs.nixlore.dev>
References: <340252@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/340252#issuecomment-2336784932
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Bisect claims that 9550eb8922a4ff28fcdc14b32bd28553d050dd8c `python312: 3.12.5 -> 3.12.6` broke `python3Packages.poetry-core` in `staging` as:
```
$ nix build --no-link github:NixOS/nixpkgs/staging#python3Packages.poetry-core -L
...
python3.12-poetry-core> tests/version/test_requirements.py ...........................F.         [100%]
python3.12-poetry-core> =================================== FAILURES ===================================
python3.12-poetry-core> _____________ test_invalid_requirement[name @ file:.-invalid URL] ______________
python3.12-poetry-core> string = 'name @ file:.', exception = 'invalid URL'
python3.12-poetry-core>     @pytest.mark.parametrize(
python3.12-poetry-core>         ["string", "exception"],
python3.12-poetry-core>         [
python3.12-poetry-core>             ("foo!", "Unexpected character at column 4\n\nfoo!\n   ^\n"),
python3.12-poetry-core>             ("foo (>=bar)", 'invalid version constraint ">=bar"'),
python3.12-poetry-core>             ("name @ file:.", "invalid URL"),
python3.12-poetry-core>             ("name @ file:/.", "invalid URL"),
python3.12-poetry-core>         ],
python3.12-poetry-core>     )
python3.12-poetry-core>     def test_invalid_requirement(string: str, exception: str) -> None:
python3.12-poetry-core> >       with pytest.raises(
python3.12-poetry-core>             InvalidRequirement,
python3.12-poetry-core>             match=re.escape(f"The requirement is invalid: {exception}"),
python3.12-poetry-core>         ):
python3.12-poetry-core> E       Failed: DID NOT RAISE <class 'poetry.core.version.requirements.InvalidRequirement'>
python3.12-poetry-core> tests/version/test_requirements.py:130: Failed
python3.12-poetry-core> =========================== short test summary info ============================
python3.12-poetry-core> FAILED tests/version/test_requirements.py::test_invalid_requirement[name @ file:.-invalid URL] - Failed: DID NOT RAISE <class 'poetry.core.version.requirements.InvalidRequi...
python3.12-poetry-core> ========== 1 failed, 2035 passed, 3 skipped, 11 deselected in 14.51s ===========
```
