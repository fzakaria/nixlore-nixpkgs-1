From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python311Packages.pygame: 2.6.0 -> 2.6.1
Date: Tue, 01 Oct 2024 22:29:03 +0000
Message-ID: <322423.c2387196676@nixpkgs.nixlore.dev>
In-Reply-To: <322423@nixpkgs.nixlore.dev>
References: <322423@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/322423#issuecomment-2387196676
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> There is only a [single test failing](https://github.com/pygame/pygame/blob/b92c0da9d1b5eba6c813138790fc1ab6cea0252c/test/mixer_test.py#L861):
> 
> ```
> ======================================================================
> FAIL: test_queue (pygame.tests.mixer_test.ChannelTypeTest.test_queue)
> Ensure the Channel.queue() works correctly
> ----------------------------------------------------------------------
> Traceback (most recent call last):
>   File "/nix/store/xmp7j0nrmayqlvqaabhmdhwnw351wzl5-python3.12-pygame-2.6.1/lib/python3.12/site-packages/pygame/tests/mixer_test.py", line 861, in test_queue
>     self.assertFalse(channel.get_busy())
> AssertionError: True is not false
> 
> ----------------------------------------------------------------------
> Ran 75 tests in 11.849s
> 
> FAILED (failures=1, skipped=1, expected failures=2)
> ```
> 
> I am not sure about how to skip it.

@illume I am sorry to ping you here, but do you have an idea why this test could fail ?
Also, if I may, is there a simple way to skip this specific test ?
We run the test suite using `python -m pygame.tests`. I have tried to look at the tag system, but wasn't able to successfully skip this one.
Thank you in advance for your help :)
