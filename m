From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jenkinsapi: fix build
Date: Sat, 13 Apr 2024 22:59:59 +0000
Message-ID: <289972.c2053787481@nixpkgs.nixlore.dev>
In-Reply-To: <289972@nixpkgs.nixlore.dev>
References: <289972@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/289972#issuecomment-2053787481
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 289972` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  4 packages failed to build:

- python311Packages.jenkinsapi
- python311Packages.jenkinsapi.dist
- python312Packages.jenkinsapi
- python312Packages.jenkinsapi.dist
```
jenkinsapi> _______________ test_build_env_vars_wo_injected_env_vars_plugin ________________
jenkinsapi> 
jenkinsapi> monkeypatch = <_pytest.monkeypatch.MonkeyPatch object at 0x7ffff50c4ce0>
jenkinsapi> build = <jenkinsapi.build.Build foo #1>
jenkinsapi> 
jenkinsapi>     def test_build_env_vars_wo_injected_env_vars_plugin(monkeypatch, build):
jenkinsapi>         def fake_get_data(cls, tree=None, params=None):
jenkinsapi>             raise requests.HTTPError("404")
jenkinsapi>     
jenkinsapi>         monkeypatch.setattr(Build, "get_data", fake_get_data)
jenkinsapi>     
jenkinsapi>         with pytest.raises(requests.HTTPError) as excinfo:
jenkinsapi> >           with pytest.warns(None) as record:
jenkinsapi> 
jenkinsapi> jenkinsapi_tests/unittests/test_build.py:255: 
jenkinsapi> _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ 
jenkinsapi> 
jenkinsapi> self = WarningsChecker(record=True), expected_warning = None, match_expr = None
jenkinsapi> 
jenkinsapi>     def __init__(
jenkinsapi>         self,
jenkinsapi>         expected_warning: Optional[
jenkinsapi>             Union[Type[Warning], Tuple[Type[Warning], ...]]
jenkinsapi>         ] = Warning,
jenkinsapi>         match_expr: Optional[Union[str, Pattern[str]]] = None,
jenkinsapi>         *,
jenkinsapi>         _ispytest: bool = False,
jenkinsapi>     ) -> None:
jenkinsapi>         check_ispytest(_ispytest)
jenkinsapi>         super().__init__(_ispytest=True)
jenkinsapi>     
jenkinsapi>         msg = "exceptions must be derived from Warning, not %s"
jenkinsapi>         if expected_warning is None:
jenkinsapi> >           warnings.warn(WARNS_NONE_ARG, stacklevel=4)
jenkinsapi> E           pytest.PytestRemovedIn8Warning: Passing None has been deprecated.
jenkinsapi> E           See https://docs.pytest.org/en/latest/how-to/capture-warnings.html#additional-use-cases-of-warnings-in-tests for alternatives in common use cases.
```
