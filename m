From: "TilCreator" <TilCreator@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: octodns-providers.bind
Date: Fri, 11 Dec 2026 17:54:49 +0000
Message-ID: <600935@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/600935
X-GitHub-Login: TilCreator
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261211175449.Lscj7hrsjUA9tVEBDSFackycFjh2ZDdyj_UIfE0vV8Q@z>

### Nixpkgs version

- Stable (26.11)

### Steps to reproduce

`nix build nixpkgs/nixos-26.11#octodns-providers.bind`
(`nix build nixpkgs/dd3cfcafd3168dacca0c76edcb40f60247041ade#octodns-providers.bind`)

### Can Hydra reproduce this build failure?

Yes, Hydra can reproduce this build failure.

### Link to Hydra build job

https://hydra.nixos.org/build/356156342

### Relevant log output
```console
...
Running phase: pytestCheckPhase
@nix {"action":"setPhase","phase":"pytestCheckPhase"}
Executing pytestCheckPhase
pytest flags: -m pytest -W ignore::DeprecationWarning
============================= test session starts ==============================
platform linux -- Python 3.14.10, pytest-9.1.1, pluggy-1.7.0
rootdir: /build/source
configfile: pyproject.toml
collected 0 items / 1 error                                                    

==================================== ERRORS ====================================
_____________ ERROR collecting tests/test_provider_octodns_bind.py _____________
tests/test_provider_octodns_bind.py:47: in <module>
    class TestAxfrSource(TestCase):
tests/test_provider_octodns_bind.py:50: in TestAxfrSource
    forward_zonefile = dns.zone.from_file(
/nix/store/wdhw2lds36r7r0nssmalg143ss11lb58-python3.14-dnspython-2.9.2/lib/python3.14/site-packages/dns/zone.py:1471: in from_file
    return _from_text(
/nix/store/wdhw2lds36r7r0nssmalg143ss11lb58-python3.14-dnspython-2.9.2/lib/python3.14/site-packages/dns/zone.py:1317: in _from_text
    reader.read()
/nix/store/wdhw2lds36r7r0nssmalg143ss11lb58-python3.14-dnspython-2.9.2/lib/python3.14/site-packages/dns/zonefile.py:605: in read
    raise ex.with_traceback(tb) from None
/nix/store/wdhw2lds36r7r0nssmalg143ss11lb58-python3.14-dnspython-2.9.2/lib/python3.14/site-packages/dns/zonefile.py:598: in read
    self._rr_line()
/nix/store/wdhw2lds36r7r0nssmalg143ss11lb58-python3.14-dnspython-2.9.2/lib/python3.14/site-packages/dns/zonefile.py:338: in _rr_line
    rd = dns.rdata.from_text(
/nix/store/wdhw2lds36r7r0nssmalg143ss11lb58-python3.14-dnspython-2.9.2/lib/python3.14/site-packages/dns/rdata.py:903: in from_text
    with dns.exception.ExceptionWrapper(dns.exception.SyntaxError):
         ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
/nix/store/wdhw2lds36r7r0nssmalg143ss11lb58-python3.14-dnspython-2.9.2/lib/python3.14/site-packages/dns/exception.py:165: in __exit__
    raise self.exception_class(str(exc_val)) from exc_val
E   dns.exception.SyntaxError: ./tests/zones/unit.tests.tst:61: certificate association data length inconsistent with matching type
=========================== short test summary info ============================
ERROR tests/test_provider_octodns_bind.py - dns.exception.SyntaxError: ./tests/zones/unit.tests.tst:61: certificate ass...
!!!!!!!!!!!!!!!!!!!! Interrupted: 1 error during collection !!!!!!!!!!!!!!!!!!!!
=============================== 1 error in 0.67s ===============================
```
### Additional context

The bind provider is used as an input in https://github.com/Janik-Haag/NixOS-DNS, so it breaks more than just one provider.

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.18.65, NixOS, 26.05 (Yarara), 26.05.20261129.9aa1957`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Lix, like Nix) 2.94.3
System type: x86_64-linux
Additional system types: aarch64-linux, i686-linux, riscv64-linux
Features: gc, signed-caches
System configuration file: /etc/nix/nix.conf
User configuration files: /home/tilcreator/.config/nix/nix.conf
Store directory: /nix/store
State directory: /nix/var/nix
Data directory: /nix/store/6n4axnhcm8wdc3y2wxarz3i17lba530r-lix-2.94.3/share`
 - nixpkgs: `/nix/store/pdybkdjjp2p60myrw36ri5np3nfps30r-source`

### Notify maintainers

@anthonyroussel

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)

### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+label%3A%220.kind%3A+build+failure%22).
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.
- [x] I assert that I have read the [automation/AI policy](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy) and that this issue report complies with it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/600935
