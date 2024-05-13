From: "stv0g" <stv0g@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: python3.11-dnspython
Date: Mon, 13 May 2024 14:50:16 +0000
Message-ID: <311390@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/311390
X-GitHub-Login: stv0g
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Steps To Reproduce

Steps to reproduce the behavior:
1. build `pynitrokey`

### Build log
```
Executing pytestCheckPhase
============================= test session starts ==============================
platform darwin -- Python 3.11.9, pytest-8.1.1, pluggy-1.4.0
rootdir: /private/tmp/nix-build-python3.11-dnspython-2.6.1.drv-0/dnspython-2.6.1
configfile: pyproject.toml
collected 1345 items / 1 deselected / 1344 selected

tests/test_address.py ....                                               [  0%]
tests/test_async.py ..........ss..............s....F.................    [  3%]
tests/test_bugs.py .......                                               [  4%]
tests/test_constants.py .....                                            [  4%]
tests/test_ddr.py ..                                                     [  4%]
tests/test_dnssec.py ................................................... [  8%]
..............                                                           [  9%]
tests/test_dnssecalgs.py .........                                       [ 10%]
tests/test_doh.py ssssss                                                 [ 10%]
tests/test_doq.py ss                                                     [ 11%]
tests/test_edns.py ...............                                       [ 12%]
tests/test_entropy.py .....                                              [ 12%]
tests/test_exceptions.py .....                                           [ 12%]
tests/test_features.py .ss.                                              [ 13%]
tests/test_flags.py ............                                         [ 14%]
tests/test_generate.py .................                                 [ 15%]
tests/test_grange.py ..........                                          [ 16%]
tests/test_immutable.py ......                                           [ 16%]
tests/test_message.py .................s................................ [ 20%]
........................                                                 [ 22%]
tests/test_name.py ............s.............s.......................... [ 26%]
..........................ss.........s.......................s.......... [ 31%]
.........................sss......................                       [ 35%]
tests/test_namedict.py ......................                            [ 36%]
tests/test_nsec3.py ..                                                   [ 36%]
tests/test_nsec3_hash.py ...                                             [ 37%]
tests/test_ntoaaton.py ................................................  [ 40%]
tests/test_processing_order.py ..........                                [ 41%]
tests/test_query.py .......................ssssssssssss................  [ 45%]
tests/test_rdata.py .................................................... [ 49%]
...........s..........................                                   [ 51%]
tests/test_rdataset.py ..s...............                                [ 53%]
tests/test_rdtypeandclass.py ..........................                  [ 55%]
tests/test_rdtypeanydnskey.py ..                                         [ 55%]
tests/test_rdtypeanyeui.py ........................                      [ 57%]
tests/test_rdtypeanyloc.py ....                                          [ 57%]
tests/test_rdtypeanytkey.py ....                                         [ 57%]
tests/test_renderer.py .....                                             [ 58%]
tests/test_resolution.py ...............................                 [ 60%]
tests/test_resolver.py ..............................s.............F.... [ 64%]
..s.............F......s.............F..........sssssss                  [ 68%]
tests/test_resolver_override.py F.............                           [ 69%]
tests/test_rrset.py .s....................                               [ 70%]
tests/test_rrset_reader.py ............                                  [ 71%]
tests/test_serial.py ...........                                         [ 72%]
tests/test_set.py ...................................................    [ 76%]
tests/test_svcb.py ................                                      [ 77%]
tests/test_tokenizer.py ................................................ [ 81%]
                                                                         [ 81%]
tests/test_transaction.py .............................................. [ 84%]
.                                                                        [ 84%]
tests/test_tsig.py ....................                                  [ 86%]
tests/test_tsigkeyring.py .......                                        [ 86%]
tests/test_ttl.py .......                                                [ 87%]
tests/test_update.py .......................                             [ 88%]
tests/test_wire.py .......                                               [ 89%]
tests/test_xfr.py ...........................ssss                        [ 91%]
tests/test_zone.py ........s............................................ [ 95%]
................................................                         [ 99%]
tests/test_zonedigest.py ...........                                     [100%]

=================================== FAILURES ===================================
_________________________ AsyncTests.testZoneForName2 __________________________

self = <tests.test_async.AsyncTests testMethod=testZoneForName2>

    def testZoneForName2(self):
        async def run():
            name = dns.name.from_text("a.b.www.dnspython.org.")
            return await dns.asyncresolver.zone_for_name(name)

        ezname = dns.name.from_text("dnspython.org.")
>       zname = self.async_run(run)

tests/test_async.py:291:
_ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _
tests/test_async.py:182: in async_run
    return asyncio.run(afunc())
/nix/store/nmy6fyvrl4lyvn69nsliigpk0rhi4b4f-python3-3.11.9/lib/python3.11/asyncio/runners.py:190: in run
    return runner.run(main)
/nix/store/nmy6fyvrl4lyvn69nsliigpk0rhi4b4f-python3-3.11.9/lib/python3.11/asyncio/runners.py:118: in run
    return self._loop.run_until_complete(task)
/nix/store/nmy6fyvrl4lyvn69nsliigpk0rhi4b4f-python3-3.11.9/lib/python3.11/asyncio/base_events.py:654: in run_until_complete
    return future.result()
tests/test_async.py:288: in run
    return await dns.asyncresolver.zone_for_name(name)
dns/asyncresolver.py:382: in zone_for_name
    answer = await resolver.resolve(
dns/asyncresolver.py:86: in resolve
    (nameserver, tcp, backoff) = resolution.next_nameserver()
_ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _

self = <dns.resolver._Resolution object at 0x106c2fa50>

    def next_nameserver(self) -> Tuple[dns.nameserver.Nameserver, bool, float]:
        if self.retry_with_tcp:
            assert self.nameserver is not None
            assert not self.nameserver.is_always_max_size()
            self.tcp_attempt = True
            self.retry_with_tcp = False
            return (self.nameserver, True, 0)

        backoff = 0.0
        if not self.current_nameservers:
            if len(self.nameservers) == 0:
                # Out of things to try!
>               raise NoNameservers(request=self.request, errors=self.errors)
E               dns.resolver.NoNameservers: All nameservers failed to answer the query a.b.www.dnspython.org. IN SOA: Server Do53:172.23.157.1@53 answered REFUSED

dns/resolver.py:763: NoNameservers
______________________ LiveResolverTests.testZoneForName2 ______________________

self = <tests.test_resolver.LiveResolverTests testMethod=testZoneForName2>

    def testZoneForName2(self):
        name = dns.name.from_text("a.b.www.dnspython.org.")
        ezname = dns.name.from_text("dnspython.org.")
>       zname = dns.resolver.zone_for_name(name)

tests/test_resolver.py:642:
_ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _
dns/resolver.py:1706: in zone_for_name
    answer = resolver.resolve(
dns/resolver.py:1318: in resolve
    (nameserver, tcp, backoff) = resolution.next_nameserver()
_ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _

self = <dns.resolver._Resolution object at 0x110206050>

    def next_nameserver(self) -> Tuple[dns.nameserver.Nameserver, bool, float]:
        if self.retry_with_tcp:
            assert self.nameserver is not None
            assert not self.nameserver.is_always_max_size()
            self.tcp_attempt = True
            self.retry_with_tcp = False
            return (self.nameserver, True, 0)

        backoff = 0.0
        if not self.current_nameservers:
            if len(self.nameservers) == 0:
                # Out of things to try!
>               raise NoNameservers(request=self.request, errors=self.errors)
E               dns.resolver.NoNameservers: All nameservers failed to answer the query a.b.www.dnspython.org. IN SOA: Server Do53:172.23.157.1@53 answered REFUSED

dns/resolver.py:763: NoNameservers
___________________ SelectResolverTestCase.testZoneForName2 ____________________

self = <tests.test_resolver.SelectResolverTestCase testMethod=testZoneForName2>

    def testZoneForName2(self):
        name = dns.name.from_text("a.b.www.dnspython.org.")
        ezname = dns.name.from_text("dnspython.org.")
>       zname = dns.resolver.zone_for_name(name)

tests/test_resolver.py:642:
_ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _
dns/resolver.py:1706: in zone_for_name
    answer = resolver.resolve(
dns/resolver.py:1318: in resolve
    (nameserver, tcp, backoff) = resolution.next_nameserver()
_ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _

self = <dns.resolver._Resolution object at 0x1102076d0>

    def next_nameserver(self) -> Tuple[dns.nameserver.Nameserver, bool, float]:
        if self.retry_with_tcp:
            assert self.nameserver is not None
            assert not self.nameserver.is_always_max_size()
            self.tcp_attempt = True
            self.retry_with_tcp = False
            return (self.nameserver, True, 0)

        backoff = 0.0
        if not self.current_nameservers:
            if len(self.nameservers) == 0:
                # Out of things to try!
>               raise NoNameservers(request=self.request, errors=self.errors)
E               dns.resolver.NoNameservers: All nameservers failed to answer the query a.b.www.dnspython.org. IN SOA: Server Do53:172.23.157.1@53 answered REFUSED

dns/resolver.py:763: NoNameservers
____________________ PollResolverTestCase.testZoneForName2 _____________________

self = <tests.test_resolver.PollResolverTestCase testMethod=testZoneForName2>

    def testZoneForName2(self):
        name = dns.name.from_text("a.b.www.dnspython.org.")
        ezname = dns.name.from_text("dnspython.org.")
>       zname = dns.resolver.zone_for_name(name)

tests/test_resolver.py:642:
_ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _
dns/resolver.py:1706: in zone_for_name
    answer = resolver.resolve(
dns/resolver.py:1318: in resolve
    (nameserver, tcp, backoff) = resolution.next_nameserver()
_ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _

self = <dns.resolver._Resolution object at 0x110639a50>

    def next_nameserver(self) -> Tuple[dns.nameserver.Nameserver, bool, float]:
        if self.retry_with_tcp:
            assert self.nameserver is not None
            assert not self.nameserver.is_always_max_size()
            self.tcp_attempt = True
            self.retry_with_tcp = False
            return (self.nameserver, True, 0)

        backoff = 0.0
        if not self.current_nameservers:
            if len(self.nameservers) == 0:
                # Out of things to try!
>               raise NoNameservers(request=self.request, errors=self.errors)
E               dns.resolver.NoNameservers: All nameservers failed to answer the query a.b.www.dnspython.org. IN SOA: Server Do53:172.23.157.1@53 answered REFUSED

dns/resolver.py:763: NoNameservers
____________ OverrideSystemResolverTestCase.test_basic_getaddrinfo _____________

self = <tests.test_resolver_override.OverrideSystemResolverTestCase testMethod=test_basic_getaddrinfo>

    @unittest.skipIf(
        sys.platform == "win32", "avoid windows original getaddrinfo issues"
    )
    def test_basic_getaddrinfo(self):
        self.assertTrue(
            self.equivalent("dns.google", 53, socket.AF_INET, socket.SOCK_DGRAM)
        )
>       self.assertTrue(
            self.equivalent("dns.google", 53, socket.AF_INET6, socket.SOCK_DGRAM)
        )
E       AssertionError: False is not true

tests/test_resolver_override.py:104: AssertionError
----------------------------- Captured stdout call -----------------------------
NOT EQUIVALENT
[(<AddressFamily.AF_INET6: 30>, <SocketKind.SOCK_DGRAM: 2>, 17, '', ('2001:4860:4860::8888', 53, 0, 0)), (<AddressFamily.AF_INET6: 30>, <SocketKind.SOCK_DGRAM: 2>, 17, '', ('2001:4860:4860::8844', 53, 0, 0))]
[(<AddressFamily.AF_INET6: 30>, <SocketKind.SOCK_DGRAM: 2>, 17, '', ('::ffff:8.8.8.8', 53, 0, 0)), (<AddressFamily.AF_INET6: 30>, <SocketKind.SOCK_DGRAM: 2>, 17, '', ('::ffff:8.8.4.4', 53, 0, 0))]
=========================== short test summary info ============================
FAILED tests/test_async.py::AsyncTests::testZoneForName2 - dns.resolver.NoNameservers: All nameservers failed to answer the query a.b....
FAILED tests/test_resolver.py::LiveResolverTests::testZoneForName2 - dns.resolver.NoNameservers: All nameservers failed to answer the query a.b....
FAILED tests/test_resolver.py::SelectResolverTestCase::testZoneForName2 - dns.resolver.NoNameservers: All nameservers failed to answer the query a.b....
FAILED tests/test_resolver.py::PollResolverTestCase::testZoneForName2 - dns.resolver.NoNameservers: All nameservers failed to answer the query a.b....
FAILED tests/test_resolver_override.py::OverrideSystemResolverTestCase::test_basic_getaddrinfo - AssertionError: False is not true
===== 5 failed, 1286 passed, 53 skipped, 1 deselected in 85.83s (0:01:25) ======
/nix/store/g224xn9nwzf16jr94f1jx4jsnlazkl2a-stdenv-darwin/setup: line 1588: pop_var_context: head of shell_variables not a function context
```
### Additional context

Build using nixpkgs rev 126f49a01de5b7e35a43fd43f891ecf6d3a51459

Seems like the dnspython tests are just broken on Darwin?

### Notify maintainers

@gador

### Metadata

Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
 - system: `"aarch64-darwin"`
 - host os: `Darwin 23.5.0, macOS 14.5`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.18.2`
 - channels(root): `"nixpkgs"`
 - nixpkgs: `/nix/store/j10523yhkcc34478azkgcl70yzcx6j2j-source`
```
---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/311390
