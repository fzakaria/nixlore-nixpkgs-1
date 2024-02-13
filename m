From: "brianmcgillion" <brianmcgillion@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: python311.pkgs.grip
Date: Tue, 13 Feb 2024 08:10:23 +0000
Message-ID: <288478@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/288478
X-GitHub-Login: brianmcgillion
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Steps To Reproduce

Steps to reproduce the behavior:
1. include python3.pkgs.grip in configuration
2. Checkout unstable to:
```
"nixpkgs": {
       "locked": {
       "lastModified": 1707689078,
        "narHash": "sha256-UUGmRa84ZJHpGZ1WZEBEUOzaPOWG8LZ0yPg1pdDF/yM=",
        "owner": "NixOS",
        "repo": "nixpkgs",
        "rev": "f9d39fb9aff0efee4a3d5f4a6d7c17701d38a1d8",
        "type": "github"
  }
```
### Build log
```
Running phase: installCheckPhase
============================= test session starts ==============================
platform linux -- Python 3.11.7, pytest-7.4.4, pluggy-1.4.0
rootdir: /build/source
configfile: pytest.ini
collecting ... ^Mcollected 22 items / 6 deselected / 16 selected                                

tests/test_api.py ..........F

=================================== FAILURES ===================================
___________________________________ test_app ___________________________________

monkeypatch = <_pytest.monkeypatch.MonkeyPatch object at 0x7ffff51b77d0>
tmpdir = local('/build/pytest-of-nixbld/pytest-0/test_app0')

    def test_app(monkeypatch, tmpdir):
        monkeypatch.setenv('GRIPHOME', str(tmpdir))
        zero_path = input_filename('zero.md')
        zero_output = output_file('app', 'zero.html')
        gfm_test_path = input_filename('gfm-test.md')
        gfm_test_output = output_file('app', 'gfm-test.html')
        assets = GitHubAssetManagerMock()
    
        with GitHubRequestsMock() as responses:
>           assert Grip(zero_path, assets=assets).render() == zero_output

tests/test_api.py:260: 
_ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ 

self = <Grip 'grip.app'>, route = '/'

    def render(self, route=None):
        """
        Renders the application and returns the HTML unicode that would
        normally appear when visiting in the browser.
        """
        if route is None:
            route = '/'
        with self.test_client() as c:
            response = c.get(route, follow_redirects=True)
>           encoding = response.charset
E           AttributeError: 'WrapperTestResponse' object has no attribute 'charset'

grip/app.py:400: AttributeError
=========================== short test summary info ============================
FAILED tests/test_api.py::test_app - AttributeError: 'WrapperTestResponse' object has no attribute 'charset'
!!!!!!!!!!!!!!!!!!!!!!!!!! stopping after 1 failures !!!!!!!!!!!!!!!!!!!!!!!!!!!
================== 1 failed, 10 passed, 6 deselected in 0.27s ==================
```
### Additional context

Add any other context about the problem here.

### Notify maintainers

@mweinelt

### Metadata
```
❯ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.7.4, NixOS, 24.05 (Uakari), 24.05.20240207.f8e2ebd`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.1`
 - nixpkgs: `/nix/store/snp5f95xhkz89kdw9703kana3m6xfd0a-source`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/288478
