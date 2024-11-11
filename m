From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [24.05] python312Packages.celery: disable flaky test
Date: Mon, 11 Nov 2024 01:44:54 +0000
Message-ID: <354728.c2467072478@nixpkgs.nixlore.dev>
In-Reply-To: <354728@nixpkgs.nixlore.dev>
References: <354728@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354728#issuecomment-2467072478
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That's exactly the failure we're seeing on stable though:
```
=================================== FAILURES ===================================
_____________________ UtilsTest.test_parse_email_addresses _____________________

self = <tests.test_utils.UtilsTest testMethod=test_parse_email_addresses>

    def test_parse_email_addresses(self):
>       self.assertEqual(
            parse_email_addresses('=?UTF-8?B?0J7Qu9C1=?= <name@company.ru>,\r\n "\'\\"z, z\\"\'" <ya@ya.ru>\f'),
            (EmailAddress('Оле', 'name@company.ru'),
             EmailAddress('\'"z, z"\'', 'ya@ya.ru'))
        )
E       AssertionError: Tuples differ: () != (EmailAddress(name='Оле', email='name@comp[55 chars]ru'))
E       
E       Second tuple contains 2 additional elements.
E       First extra element 0:
E       EmailAddress(name='Оле', email='name@company.ru')
E       
E       - ()
E       + (EmailAddress(name='Оле', email='name@company.ru'),
E       +  EmailAddress(name='\'"z, z"\'', email='ya@ya.ru'))
```
