From: "phodina" <phodina@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Waveforms
Date: Thu, 24 Apr 2025 07:58:51 +0000
Message-ID: <394237.c2826711590@nixpkgs.nixlore.dev>
In-Reply-To: <394237@nixpkgs.nixlore.dev>
References: <394237@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/394237#issuecomment-2826711590
X-GitHub-Login: phodina
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The problem is the device enumeration:
```
lsusb
Bus 005 Device 016: ID 1443:7003 Digilent Digilent USB Device

cat test.py
import dwfpy as dwf

with dwf.Device() as device:
    print('Generating a 1kHz sine wave on WaveGen channel 1...')
    device.analog_output['ch1'].setup('sine', frequency=1e3, amplitude=1, start=True)
    input('Press Enter key to exit.')
    
python3 test.py 
Traceback (most recent call last):
  File "/home/pethod/Luxonis/waveforms/test.py", line 3, in <module>
    with dwf.Device() as device:
         ^^^^^^^^^^^^
  File "/home/pethod/Luxonis/waveforms/dwfpy/src/dwfpy/device.py", line 78, in __enter__
    self.open()
  File "/home/pethod/Luxonis/waveforms/dwfpy/src/dwfpy/device.py", line 221, in open
    raise DeviceNotFound("Device not found")
dwfpy.exceptions.DeviceNotFound: Device not found
```
Works on Fedora if I install it through `pip`.
