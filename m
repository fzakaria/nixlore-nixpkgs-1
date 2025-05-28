From: "mcdonc" <mcdonc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] Add multiple GPIO related packages by @joan2937
Date: Wed, 28 May 2025 07:37:07 +0000
Message-ID: <352308.c2915292797@nixpkgs.nixlore.dev>
In-Reply-To: <352308@nixpkgs.nixlore.dev>
References: <352308@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/352308#issuecomment-2915292797
X-GitHub-Login: mcdonc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For the record, I can confirm that both lgpio and the Python 3.12 bindings for it compile and run, however via gpiozero on an RPi 4 running NixOS, it complains:

```
/nix/store/2gpij2mn31z0hnfy0803m9w34jzyjbhk-python3-3.12.10-env/lib/python3.12/site-packages/gpiozero/devices.py:300: PinFactoryFallback: Falling back from lgpio: 'can not open gpiochip'
```

I indeed have /dev/gpiochip0 and /dev/gpiochip1:

```
❯ ls -al /dev/gpiochip*
crw------- 1 root root 254, 0 May 28 00:47 /dev/gpiochip0
crw------- 1 root root 254, 1 May 28 00:47 /dev/gpiochip1

```

I suppose this might be a permissions issue, but the user running the service is at least in the "gpio" and "kmem"  groups, which may mean nothing.

I'd like to confirm that this PR works for all of lgpio, rgpio and pigpio, and give it a "hey it works for me" but I'm not sure how to configure things such that they all might work.  The RPi-specific configuration I'm using is at https://github.com/mcdonc/.nixconfig/blob/master/hosts/roles/rpi4.nix
