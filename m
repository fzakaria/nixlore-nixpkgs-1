From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python311Packages.pygame: 2.6.0 -> 2.6.1
Date: Mon, 30 Sep 2024 07:04:36 +0000
Message-ID: <322423.c2382276694@nixpkgs.nixlore.dev>
In-Reply-To: <322423@nixpkgs.nixlore.dev>
References: <322423@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/322423#issuecomment-2382276694
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There is only a [single test failing](https://github.com/pygame/pygame/blob/b92c0da9d1b5eba6c813138790fc1ab6cea0252c/test/mixer_test.py#L861):
```
======================================================================
FAIL: test_queue (pygame.tests.mixer_test.ChannelTypeTest.test_queue)
Ensure the Channel.queue() works correctly
----------------------------------------------------------------------
Traceback (most recent call last):
  File "/nix/store/xmp7j0nrmayqlvqaabhmdhwnw351wzl5-python3.12-pygame-2.6.1/lib/python3.12/site-packages/pygame/tests/mixer_test.py", line 861, in test_queue
    self.assertFalse(channel.get_busy())
AssertionError: True is not false

----------------------------------------------------------------------
Ran 75 tests in 11.849s

FAILED (failures=1, skipped=1, expected failures=2)
```

I am not sure about how to skip it.
