From: "pcasaretto" <pcasaretto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Imhex darwin
Date: Mon, 29 Jul 2024 23:10:56 +0000
Message-ID: <330303.c2257161837@nixpkgs.nixlore.dev>
In-Reply-To: <330303@nixpkgs.nixlore.dev>
References: <330303@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/330303#issuecomment-2257161837
X-GitHub-Login: pcasaretto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've rebased and kept only the changes relevant for adding support for darwin (dropped the version bump).
The build is now failing with
```
calling 'postFixup' function hook 'autoPatchelfPostFixup'                                                                                             
Traceback (most recent call last):                                                                                                                    
  File "/nix/store/yxvjvrvki76nf4bshfyccf03jwv41zgp-auto-patchelf.py", line 414, in <module>                                                          
    with open_elf(interpreter_path) as interpreter:
  File "/nix/store/1sgajx2r3bkriyxzwsahhva63p08pmac-python3-3.12.4/lib/python3.12/contextlib.py", line 137, in __enter__
    return next(self.gen)
           ^^^^^^^^^^^^^^
  File "/nix/store/yxvjvrvki76nf4bshfyccf03jwv41zgp-auto-patchelf.py", line 27, in open_elf
    yield ELFFile(stream)
          ^^^^^^^^^^^^^^^
  File "/nix/store/va7nr2xsgry9vf2x9mdqwskgyqf86fr4-python3-3.12.4-env/lib/python3.12/site-packages/elftools/elf/elffile.py", line 84, in __init__
    self._identify_file()
  File "/nix/store/va7nr2xsgry9vf2x9mdqwskgyqf86fr4-python3-3.12.4-env/lib/python3.12/site-packages/elftools/elf/elffile.py", line 570, in _identify_f
ile
    elf_assert(magic == b'\x7fELF', 'Magic number does not match')
  File "/nix/store/va7nr2xsgry9vf2x9mdqwskgyqf86fr4-python3-3.12.4-env/lib/python3.12/site-packages/elftools/common/utils.py", line 80, in elf_assert
    _assert_with_exception(cond, msg, ELFError)
  File "/nix/store/va7nr2xsgry9vf2x9mdqwskgyqf86fr4-python3-3.12.4-env/lib/python3.12/site-packages/elftools/common/utils.py", line 143, in _assert_wi
th_exception
    raise exception_type(msg)
elftools.common.exceptions.ELFError: Magic number does not match
```
Is this recent code relevant for darwin?
