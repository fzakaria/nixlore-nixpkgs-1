From: "IceDBorn" <IceDBorn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] faugus-launcher: init at 1.9.6
Date: Sun, 01 Jun 2025 12:45:13 +0000
Message-ID: <402220.c2927181262@nixpkgs.nixlore.dev>
In-Reply-To: <402220@nixpkgs.nixlore.dev>
References: <402220@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/402220#issuecomment-2927181262
X-GitHub-Login: IceDBorn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I get this error:
```Traceback (most recent call last):
  File "/nix/store/bxfwxzfczp2vry1x57cf8j11n9x4adwi-faugus-launcher-1.6.1/bin/.faugus-launcher-wrapped", line 127, in get_desktop_dir
    desktop_dir = subprocess.check_output(['xdg-user-dir', 'DESKTOP'], text=True).strip()
                  ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File "/nix/store/8w718rm43x7z73xhw9d6vh8s4snrq67h-python3-3.12.10/lib/python3.12/subprocess.py", line 466, in check_output
    return run(*popenargs, stdout=PIPE, timeout=timeout, check=True,
           ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File "/nix/store/8w718rm43x7z73xhw9d6vh8s4snrq67h-python3-3.12.10/lib/python3.12/subprocess.py", line 548, in run
    with Popen(*popenargs, **kwargs) as process:
         ^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File "/nix/store/8w718rm43x7z73xhw9d6vh8s4snrq67h-python3-3.12.10/lib/python3.12/subprocess.py", line 1026, in __init__
    self._execute_child(args, executable, preexec_fn, close_fds,
  File "/nix/store/8w718rm43x7z73xhw9d6vh8s4snrq67h-python3-3.12.10/lib/python3.12/subprocess.py", line 1955, in _execute_child
    raise child_exception_type(errno_num, err_msg, err_filename)
FileNotFoundError: [Errno 2] No such file or directory: 'xdg-user-dir'

During handling of the above exception, another exception occurred:

Traceback (most recent call last):
  File "/nix/store/bxfwxzfczp2vry1x57cf8j11n9x4adwi-faugus-launcher-1.6.1/bin/.faugus-launcher-wrapped", line 133, in <module>
    desktop_dir = get_desktop_dir()
                  ^^^^^^^^^^^^^^^^^
  File "/nix/store/bxfwxzfczp2vry1x57cf8j11n9x4adwi-faugus-launcher-1.6.1/bin/.faugus-launcher-wrapped", line 130, in get_desktop_dir
    print(_("xdg-user-dir not found or failed; falling back to ~/Desktop"))
          ^
NameError: name '_' is not defined
```
