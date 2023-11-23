From: "qitta" <qitta@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: No /dev/spidev0.0 after enabling device tree overlay on raspberry pi 4
Date: Thu, 23 Nov 2023 08:35:40 +0000
Message-ID: <268713.c1823980941@nixpkgs.nixlore.dev>
In-Reply-To: <268713@nixpkgs.nixlore.dev>
References: <268713@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/268713#issuecomment-1823980941
X-GitHub-Login: qitta
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@ramonacat Thanks, this seems to give me at least `/dev/spidev0.0` and `/dev/spidev0.1`. Does `/dev/spidev0.0` and `/dev/spidev0.1` work properly for you? I am somehow still have a permission issue, even though udev rules are set, gpio/spi/i2c groups exist and user is member of those groups I get the following error message when trying to use spi with an ssd1309 oled display with python and luma.oled library:
```
Traceback (most recent call last):
  File "/home/pru/test.py", line 9, in <module>
    serial = spi(device=0, port=0)
             ^^^^^^^^^^^^^^^^^^^^^
  File "/home/pru/luma-env/lib/python3.11/site-packages/luma/core/interface/serial.py", line 302, in __init__
    bitbang.__init__(self, gpio, transfer_size, reset_hold_time, reset_release_time, DC=gpio_DC, RST=gpio_RST)
  File "/home/pru/luma-env/lib/python3.11/site-packages/luma/core/interface/serial.py", line 190, in __init__
    self._DC = self._configure(kwargs.get("DC"))
               ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File "/home/pru/luma-env/lib/python3.11/site-packages/luma/core/interface/serial.py", line 203, in _configure
    self._gpio.setup(pin, self._gpio.OUT)
RuntimeError: No access to /dev/mem.  Try running as root!
```
