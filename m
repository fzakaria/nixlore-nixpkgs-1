From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] coredns: 1.11.3 -> 1.12.1
Date: Thu, 05 Jun 2025 06:58:31 +0000
Message-ID: <400104.c2942990240@nixpkgs.nixlore.dev>
In-Reply-To: <400104@nixpkgs.nixlore.dev>
References: <400104@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/400104#issuecomment-2942990240
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The build still fails on darwin with:
```
Running phase: checkPhase
ok      github.com/coredns/coredns/core/dnsserver       0.256s
ok      github.com/coredns/coredns/plugin       0.146s
ok      github.com/coredns/coredns/plugin/acl   0.186s
ok      github.com/coredns/coredns/plugin/any   0.180s
ok      github.com/coredns/coredns/plugin/auto  0.187s
ok      github.com/coredns/coredns/plugin/autopath      0.182s
ok      github.com/coredns/coredns/plugin/azure 0.189s
--- FAIL: TestSetup (0.00s)
    setup_test.go:38: Test 6 : expected the config's ListenHosts size to be 3, was 4
    setup_test.go:38: Test 7 : expected the config's ListenHosts size to be 1, was 2
FAIL
FAIL    github.com/coredns/coredns/plugin/bind  0.178s
FAIL
```
This is the case no matter if `--option sandbox` is `true` or `false`.

Is this package expected to work on darwin?
- If no, then simply set `meta.platforms` to `lib.platforms.linux`.
- If yes, then either:
  - Conditionally [skip the tests](https://nixos.org/manual/nixpkgs/unstable/#ssec-skip-go-tests) that fail on darwin
  - or add something like this in `meta`:
  ```nix
  badPlatforms = [
    # Some tests mysteriously fail with
    # expected the config's ListenHosts size to be 1, was 2
    lib.systems.inspect.patterns.isDarwin
  ];
  ```
