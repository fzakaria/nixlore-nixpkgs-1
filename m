From: "jwillikers" <jwillikers@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: calibre: missing jpegtran
Date: Fri, 06 Dec 2024 18:48:19 +0000
Message-ID: <362529@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/362529
X-GitHub-Login: jwillikers
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Describe the bug

When running `ebook-polish --compress-images`, the `jpegtran` executable is not found.
`libjpeg-turbo` bin directory probably just needs to be added to the wrapper.
I'm not sure if other image compression tools might be missing, too.
I think Calibre supports optimizing PNG, too.

Looks like `optipng` and `cwebp` are also used. The image optimization is in [this source file](https://github.com/kovidgoyal/calibre/blob/master/src/calibre/utils/img.py). The functions begin with `optimize_` in the name.
```
Failed to process OPS/images/page_176.jpg with error:
Traceback (most recent call last):
  File "/nix/store/9p632nnv156mghi9c19gkdq49lrsfkzp-calibre-7.21.0/lib/calibre/calibre/ebooks/oeb/polish/images.py", line 34, in run
    self.compress(name, path, mt)
  File "/nix/store/9p632nnv156mghi9c19gkdq49lrsfkzp-calibre-7.21.0/lib/calibre/calibre/ebooks/oeb/polish/images.py", line 62, in compress
    func(path)
  File "/nix/store/9p632nnv156mghi9c19gkdq49lrsfkzp-calibre-7.21.0/lib/calibre/calibre/utils/img.py", line 618, in optimize_jpeg
    return run_optimizer(file_path, cmd)
           ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File "/nix/store/9p632nnv156mghi9c19gkdq49lrsfkzp-calibre-7.21.0/lib/calibre/calibre/utils/img.py", line 564, in run_optimizer
    p = subprocess.Popen(cmd, cwd=cwd, stdout=subprocess.PIPE, stderr=stderr, stdin=stdin, creationflags=creationflags)
        ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File "/nix/store/zv1kaq7f1q20x62kbjv6pfjygw5jmwl6-python3-3.12.7/lib/python3.12/subprocess.py", line 1026, in __init__
    self._execute_child(args, executable, preexec_fn, close_fds,
  File "/nix/store/zv1kaq7f1q20x62kbjv6pfjygw5jmwl6-python3-3.12.7/lib/python3.12/subprocess.py", line 1955, in _execute_child
    raise child_exception_type(errno_num, err_msg, err_filename)
FileNotFoundError: [Errno 2] No such file or directory: 'jpegtran'
```
## Steps To Reproduce

Steps to reproduce the behavior:

1. `ebook-polish --compress-images my-book-with-jpegs.epub`

## Expected behavior

No error should be reported and `jpegtran` should be found.

## Screenshots

## Additional context

## Metadata
```
 - system: `"x86_64-linux"`
 - host os: `Linux 6.11.10-300.fc41.x86_64, Fedora Linux, 41.20241205.0 (Sway Atomic), nobuild`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Lix, like Nix) 2.91.1
System type: x86_64-linux
Additional system types: aarch64-linux
Features: gc, signed-caches
System configuration file: /etc/nix/nix.conf
User configuration files: /home/jordan/.config/nix/nix.conf:/etc/xdg/nix/nix.conf
Store directory: /nix/store
State directory: /nix/var/nix
Data directory: /nix/store/lknx1arna0x37dg61ixsjbdlwcy9dvld-lix-2.91.1/share`
 - nixpkgs: `/nix/store/w66xaybnxjf5zhxapxs3pd3zp7gxk9dw-source`
```
## Notify maintainers

@pSub

---

Note for maintainers: Please tag this issue in your PR.

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/362529
