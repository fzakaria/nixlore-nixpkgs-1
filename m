From: "mcdonc" <mcdonc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] Add multiple GPIO related packages by @joan2937
Date: Wed, 28 May 2025 15:44:38 +0000
Message-ID: <352308.c2916816697@nixpkgs.nixlore.dev>
In-Reply-To: <352308@nixpkgs.nixlore.dev>
References: <352308@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/352308#issuecomment-2916816697
X-GitHub-Login: mcdonc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > The bindings compile and run
> 
> What do you mean by "the bindings [..] run"?

I mean Python 3.12 can import lgpio.  It can also import pigpio, and rgpio.

```
Python 3.12.10 (main, Apr  8 2025, 11:35:47) [GCC 14.2.1 20250322] on linux
Type "help", "copyright", "credits" or "license" for more information.
>>> import lgpio
>>> import pigpio
>>> import rgpio
```

I have discovered, though, that pigpiod won't run unless you do:

```
  boot.kernelParams = [
    "iomem=relaxed"
  ];
```

> > I haven't got past the `/nix/store/2gpij2mn31z0hnfy0803m9w34jzyjbhk-python3-3.12.10-env/lib/python3.12/site-packages/gpiozero/devices.py:300: PinFactoryFallback: Falling back from lgpio: 'can not open gpiochip'` error.
> 
> How exactly are you trying to use `gpiozero` with `lgpio`?

gpiozero attempts to use lgpio, then RPi.FPIO, then then pigpio, then a "native" homegrown system in order to set up a default "pin factory" as described at https://gpiozero.readthedocs.io/en/stable/api_pins.html#changing-the-pin-factory (those docs are out of date, they describe a different order).

The actual bit of code that raises the error when it gets around to attempting to use lgpio in its pin factory code is at https://github.com/gpiozero/gpiozero/blob/master/gpiozero/devices.py#L273, which is invoked any time somebody attempts to access a pin in order to set up a Button, for example.  This would cause it to be invoked:

```
        button = gpiozero.Button(
            pin=26,
            bounce_time=self.callbutton_bouncetime / 1000.0,
        )
```

If you try to do that with all of lgpio, rgpio, and pigpio Python bindings installed, on my 4B it spits out something like this:

```
May 28 11:36:28 lock802 doorclient-start[7238]: /nix/store/j4q7l2r5spdj58c5spjb8siwfa3hk27x-python3-3.12.10-env/lib/python3.12/site-packages/gpiozero/devices.py:300: PinFactoryFallback: Falling back from lgpio: 'can not open gpiochip'
May 28 11:36:28 lock802 doorclient-start[7238]:   warnings.warn(
May 28 11:36:28 lock802 doorclient-start[7238]: /nix/store/j4q7l2r5spdj58c5spjb8siwfa3hk27x-python3-3.12.10-env/lib/python3.12/site-packages/gpiozero/devices.py:300: PinFactoryFallback: Falling back from rpigpio: No module named 'RPi'
May 28 11:36:28 lock802 doorclient-start[7238]:   warnings.warn(
```

This is because lgpio isn't really working here, for reasons I have yet to understand, but "can not open gpiochip" is the symptom.  I even didn't install RPi.GPIO because it defintely doesn't seem to work against any recent kernel, so it skips that, and then finally seems to work via pigpio as long as pigpiod is running.

So it appears that at least pigpio is working, but not yet lgpio.  I haven't tried rgpio because I'm using GPIO via gpiozero exclusively and it's not supported, although I must admit I'm a little fuzzy when it comes to what the difference is between pigpio and rgpio.
