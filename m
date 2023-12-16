From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] platformio: patch python interpreter path
Date: Sat, 16 Dec 2023 03:32:33 +0000
Message-ID: <274574.c1858700618@nixpkgs.nixlore.dev>
In-Reply-To: <274574@nixpkgs.nixlore.dev>
References: <274574@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/274574#issuecomment-1858700618
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Building and flashing firmware based on esp-idf works. Not suspect this originates in the post_build script defined in esphome, but executed by platformio. Likely this call https://github.com/esphome/esphome/blob/dev/esphome/components/esp32/post_build.py.script#L63.
```
Building .pioenvs/esphome-766d10/firmware.bin
esptool.py v4.4
Creating esp32 image...
Merged 25 ELF sections
Successfully created esp32 image.
esp32_create_combined_bin([".pioenvs/esphome-766d10/firmware.bin"], [".pioenvs/esphome-766d10/firmware.elf"])
Pyserial is not installed for /nix/store/5k91mg4qjylxbfvrv748smfh51ppjq0g-python3-3.11.6/bin/python. Check the README for installation instructions.
Traceback (most recent call last):
  File "/home/hexa/.platformio/packages/tool-esptoolpy/esptool.py", line 31, in <module>
    import esptool
  File "/home/hexa/.platformio/packages/tool-esptoolpy/esptool/__init__.py", line 42, in <module>
    from esptool.cmds import (
  File "/home/hexa/.platformio/packages/tool-esptoolpy/esptool/cmds.py", line 14, in <module>
    from .bin_image import ELFFile, ImageSegment, LoadFirmwareImage
  File "/home/hexa/.platformio/packages/tool-esptoolpy/esptool/bin_image.py", line 14, in <module>
    from .loader import ESPLoader
  File "/home/hexa/.platformio/packages/tool-esptoolpy/esptool/loader.py", line 21, in <module>
    import serial
ModuleNotFoundError: No module named 'serial'
=============================================================================== [SUCCESS] Took 67.91 seconds ===============================================================================
INFO Successfully compiled program.
INFO Resolving IP address of esphome-766d10.local
WARNING Error with socket 6 (('192.0.2.10', 5353))): [Errno 1] Operation not permitted
Traceback (most recent call last):
  File "/nix/store/5k91mg4qjylxbfvrv748smfh51ppjq0g-python3-3.11.6/lib/python3.11/asyncio/selector_events.py", line 1196, in sendto
    self._sock.sendto(data, addr)
PermissionError: [Errno 1] Operation not permitted
INFO  -> 192.168.120.201
INFO Uploading .esphome/build/esphome-766d10/.pioenvs/esphome-766d10/firmware.bin (1257328 bytes)
Uploading: [============================================================] 100% Done...
```
