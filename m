From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tauon: 7.9.0 -> 8.0.1
Date: Wed, 14 May 2025 22:13:54 +0000
Message-ID: <405753.c2881708994@nixpkgs.nixlore.dev>
In-Reply-To: <405753@nixpkgs.nixlore.dev>
References: <405753@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/405753#issuecomment-2881708994
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Oh, i think the error was from nixpkgs-review populating the shell with multiple python versions of pysdl3 in PYTHONPATH. This is a known problem. Running it with only `tauon` in the shell gives me a GUI. It however print this error without crashing:
```
2025-05-15 00:10:24 [ ERROR ] [  t_main  ] Failed to load libXcursor.so, will try libXcursor.so.1 (t_main.py:40496)
Traceback (most recent call last):
  File "/nix/store/rdxmvih92mzdrsxxjjrcv2k1mh28w904-tauon-8.0.1/lib/python3.12/site-packages/tauon/t_modules/t_main.py", line 40494, in <module>
    xcu = ctypes.cdll.LoadLibrary("libXcursor.so")
          ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File "/nix/store/kjvgj2n3yn70hmjifg6y0bk9m4rf7jba-python3-3.12.10/lib/python3.12/ctypes/__init__.py", line 460, in LoadLibrary
    return self._dlltype(name)
           ^^^^^^^^^^^^^^^^^^^
  File "/nix/store/kjvgj2n3yn70hmjifg6y0bk9m4rf7jba-python3-3.12.10/lib/python3.12/ctypes/__init__.py", line 379, in __init__
    self._handle = _dlopen(self._name, mode)
                   ^^^^^^^^^^^^^^^^^^^^^^^^^
OSError: libXcursor.so: cannot open shared object file: No such file or directory
```
Likely the `LoadLibrary("libXcursor.so")` needs to be patched or the `bin/tauon` entrypoint needs to add `libXcursor` to the library path
