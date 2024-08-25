From: "sgiath" <sgiath@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: RNS python package does not recognize dependencies
Date: Sun, 25 Aug 2024 08:02:49 +0000
Message-ID: <336766.c2308723014@nixpkgs.nixlore.dev>
In-Reply-To: <336766@nixpkgs.nixlore.dev>
References: <336766@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/336766#issuecomment-2308723014
X-GitHub-Login: sgiath
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

OK this are the imports from the file that gets decoded:

```python
import argparse,base64,binascii,copy,hashlib,inspect,io,itertools,os,shlex,string,struct,sys,time,zlib

try:
  import serial
except ImportError:
  print('Pyserial is not installed for %s. Check the README for installation instructions.'%sys.executable)
  raise

try:
  if 'serialization' in serial.__doc__ and 'deserialization' in serial.__doc__:
    raise ImportError("\nesptool.py depends on pyserial, but there is a conflict with a currently installed package named 'serial'.\n\nYou may be able to work around this by 'pip uninstall serial; pip install pyserial' but this may break other installed Python software that depends on 'serial'.\n\nThere is no good fix for this right now, apart from configuring virtualenvs. See https://github.com/espressif/esptool/issues/269#issuecomment-385298196 for discussion of the underlying issue(s).")
except TypeError:
  pass

try:
  import serial.tools.list_ports as list_ports
except ImportError:
  print('The installed version (%s) of pyserial appears to be too old for esptool.py (Python interpreter %s). Check the README for installation instructions.'%(sys.VERSION,sys.executable))
  raise
except Exception:
  if sys.platform == 'darwin':
    list_ports = _A
  else:
    raise
```

no other imports in the rest of the file. So it seems like only the `pyserial` needs to be added.
