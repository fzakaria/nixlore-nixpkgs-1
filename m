From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] SDL2: point alias to sdl2-compat
Date: Sun, 06 Apr 2025 11:10:07 +0000
Message-ID: <393386.c2781367738@nixpkgs.nixlore.dev>
In-Reply-To: <393386@nixpkgs.nixlore.dev>
References: <393386@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/393386#issuecomment-2781367738
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Bisect says d96d13a36394c75d27f674c8de61497e0502f30a `SDL2: point alias to sdl2-compat` broke `python3Packages.pygame` ion `staging` and `staging-next` on `x86_64-linux` as:

```
$ nix build --no-link -f. python3Packages.pygame
...
FAILED (failures=7, errors=1, skipped=6)
====================================================================
ERROR: test_num_fingers (pygame.tests.touch_test.TouchTest.test_num_fingers)
----------------------------------------------------------------------
Traceback (most recent call last):
  File "/nix/store/ng89gwad6r45z0pl18n443izc8j15qa8-python3.12-pygame-2.6.1/lib/python3.12/site-packages/pygame/tests/touch_test.py", line 33, in test_num_fingers
    touch.get_num_fingers(touch.get_device(0))
pygame.error: Unknown touch device index -1234
```
