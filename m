From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] devtoolbox: init at 1.2 (and dependencies)
Date: Sat, 02 Nov 2024 13:19:39 +0000
Message-ID: <353033.rc1826568169@nixpkgs.nixlore.dev>
In-Reply-To: <353033.patch.d5eb164726f1@nixpkgs.nixlore.dev>
References: <353033@nixpkgs.nixlore.dev> <353033.patch.d5eb164726f1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/353033#discussion_r1826568169
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/uuid6/default.nix b/pkgs/development/python-modules/uuid6/default.nix

This doesn't build:
```
=================================== FAILURES ===================================
_____________________________ UUIDTests.test_time ______________________________

self = <test_uuid6.UUIDTests testMethod=test_time>

    def test_time(self):
        uuid_1 = uuid1()
        uuid_6 = uuid6()
>       self.assertAlmostEqual(uuid_6.time / 10**7, uuid_1.time / 10**7, 3)
E       AssertionError: 13949846188.257402 != 13949846188.256878 within 3 places (0.0005245208740234375 difference)

test/test_uuid6.py:144: AssertionError
=========================== short test summary info ============================
FAILED test/test_uuid6.py::UUIDTests::test_time - AssertionError: 13949846188.257402 != 13949846188.256878 within 3 places (0...
========================= 1 failed, 27 passed in 0.27s =========================
```
