From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] python311Packages.authcaptureproxy: disable failing test
Date: Thu, 16 Nov 2023 07:53:34 +0000
Message-ID: <267832@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/267832
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

disable test `test_return_timer_countdown_refresh_html` that fails with a frequency of 1/200
https://github.com/alandtse/auth_capture_proxy/issues/25

ZHF:  #265948
https://hydra.nixos.org/build/240873632
please add `0.kind ZHF fixes` label. thx
```
=================================== FAILURES ===================================
___________________ test_return_timer_countdown_refresh_html ___________________

    def test_return_timer_countdown_refresh_html():
        """Test return_timer_countdown_refresh_html."""
        for _ in range(10):
            seconds = random.randint(0, 10000000)  # nosec
            text = "".join(
                random.choice(string.ascii_letters + string.digits)  # nosec
                for _ in range(random.randint(0, 200))  # nosec
            )
            hard_refresh = seconds % 2 == 0
            result = return_timer_countdown_refresh_html(seconds, text, hard_refresh)
            soup = bs(result, "html.parser")
            assert soup.find("script", defer="defer")
            assert soup.find("script", defer="defer").contents[0].endswith(f"""({seconds});""")
            assert (
                soup.find("script", defer="defer")
                .contents[0]
                .find(f"""location.reload({str(hard_refresh).lower()});""")
                > 0
            )
            assert soup.find("body")
>           assert soup.find("body").contents[0] == text
E           assert <div id="countdown"></div> == ''

tests/test_stackoverflow.py:51: AssertionError
=========================== short test summary info ============================
FAILED tests/test_stackoverflow.py::test_return_timer_countdown_refresh_html - assert <div id="countdown"></div> == ''
========================= 1 failed, 19 passed in 1.52s =========================
/nix/store/bbxdw4rgwwl3gnajri82yidr1nlsfskf-stdenv-linux/setup: line 1596: pop_var_context: head of shell_variables not a function context
```
## Description of changes

## Things done

- Built on platform(s)
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin
- For non-Linux: Is sandboxing enabled in `nix.conf`? (See [Nix manual](https://nixos.org/manual/nix/stable/command-ref/conf-file.html))
  - [ ] `sandbox = relaxed`
  - [ ] `sandbox = true`
- [ ] Tested, as applicable:
  - [NixOS test(s)](https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests) (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
  - and/or [package tests](https://nixos.org/manual/nixpkgs/unstable/#sec-package-tests)
  - or, for functions and "core" functionality, tests in [lib/tests](https://github.com/NixOS/nixpkgs/blob/master/lib/tests) or [pkgs/test](https://github.com/NixOS/nixpkgs/blob/master/pkgs/test)
  - made sure NixOS tests are [linked](https://nixos.org/manual/nixpkgs/unstable/#ssec-nixos-tests-linking) to the relevant packages
- [ ] Tested compilation of all packages that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review rev HEAD"`. Note: all changes have to be committed, also see [nixpkgs-review usage](https://github.com/Mic92/nixpkgs-review#usage)
- [ ] Tested basic functionality of all binary files (usually in `./result/bin/`)
- [23.11 Release Notes](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2311.section.md) (or backporting [23.05 Release notes](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2305.section.md))
  - [ ] (Package updates) Added a release notes entry if the change is major or breaking
  - [ ] (Module updates) Added a release notes entry if the change is significant
  - [ ] (Module addition) Added a release notes entry if adding a new NixOS module
- [ ] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/267832
base-commit: e5bad1e6070dba6efd1c19ce3a85a6ec152e1a2b
