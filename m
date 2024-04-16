From: "aviallon" <aviallon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python311Packages.dns-lexicon: 3.16.1 -> 3.17.0
Date: Tue, 16 Apr 2024 19:23:44 +0000
Message-ID: <298157.c2059779886@nixpkgs.nixlore.dev>
In-Reply-To: <298157@nixpkgs.nixlore.dev>
References: <298157@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/298157#issuecomment-2059779886
X-GitHub-Login: aviallon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It looks like the issue might be in certbot's tests not doing things correctly, and relying on implementation details for things to work.
I will have to investigate.
```log
python3.11-certbot-dns-ovh> ____________________ AuthenticatorTest.test_cleanup_success ____________________
python3.11-certbot-dns-ovh> self = <certbot_dns_ovh._internal.tests.dns_ovh_test.AuthenticatorTest testMethod=test_cleanup_success>
python3.11-certbot-dns-ovh>     def test_cleanup_success(self: _BaseLexiconDNSAuthenticatorTestProto) -> None:
python3.11-certbot-dns-ovh>         self.auth._attempt_cleanup = True  # _attempt_cleanup | pylint: disable=protected-access
python3.11-certbot-dns-ovh>         with _patch_lexicon_client() as (mock_client, mock_operations):
python3.11-certbot-dns-ovh>             self.auth.cleanup([self.achall])
python3.11-certbot-dns-ovh> >       mock_client.assert_called()
python3.11-certbot-dns-ovh> /nix/store/380qwp1nii0ai01zrkams9qrzhr8dyk6-python3.11-certbot-2.9.0/lib/python3.11/site-packages/certbot/plugins/dns_test_common_lexicon.py:282:
python3.11-certbot-dns-ovh> _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _
python3.11-certbot-dns-ovh> self = <MagicMock name='Client' id='140737301128336'>
python3.11-certbot-dns-ovh>     def assert_called(self):
python3.11-certbot-dns-ovh>         """assert that the mock was called at least once
python3.11-certbot-dns-ovh>         """
python3.11-certbot-dns-ovh>         if self.call_count == 0:
python3.11-certbot-dns-ovh>             msg = ("Expected '%s' to have been called." %
python3.11-certbot-dns-ovh>                    (self._mock_name or 'mock'))
python3.11-certbot-dns-ovh> >           raise AssertionError(msg)
python3.11-certbot-dns-ovh> E           AssertionError: Expected 'Client' to have been called.
```
