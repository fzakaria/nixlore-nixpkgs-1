From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.colour-science: init at 0.4.6
Date: Wed, 30 Oct 2024 17:04:32 +0000
Message-ID: <280956.r2405661139@nixpkgs.nixlore.dev>
In-Reply-To: <280956@nixpkgs.nixlore.dev>
References: <280956@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/280956#pullrequestreview-2405661139
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

There is a test failure:
```
colour/quality/tests/test_cqs.py:51:
_ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _

args = (<function assert_allclose.<locals>.compare at 0x7fff0d37eca0>, array(64.11186441005214), array(64.11182201566285))
kwds = {'equal_nan': True, 'err_msg': '', 'header': 'Not equal to tolerance rtol=1e-07, atol=1e-07', 'verbose': True}

    @wraps(func)
    def inner(*args, **kwds):
        with self._recreate_cm():
>           return func(*args, **kwds)
E           AssertionError:
E           Not equal to tolerance rtol=1e-07, atol=1e-07
E
E           Mismatched elements: 1 / 1 (100%)
E           Max absolute difference: 4.2394389282662814e-05
E           Max relative difference: 6.612569718000784e-07
E            x: array(64.11186441005214)
E            y: array(64.11182201566285)
```
