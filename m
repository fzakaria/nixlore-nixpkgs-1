From: "Prince213" <Prince213@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.pyqt6: fix support for dbus-python
Date: Wed, 12 Mar 2025 13:01:06 +0000
Message-ID: <389179.c2717812048@nixpkgs.nixlore.dev>
In-Reply-To: <389179@nixpkgs.nixlore.dev>
References: <389179@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/389179#issuecomment-2717812048
X-GitHub-Login: Prince213
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@SuperSandro2000

```sh
$ nix build -o before github:NixOS/nixpkgs/master#python3Packages.pyqt6
$ nix build -o after github:Prince213/nixpkgs/pyqt6-dbus#python3Packages.pyqt6
$ ls -l before/lib/python3.12/site-packages/dbus/mainloop/pyqt6.abi3.so
ls: cannot access 'before/lib/python3.12/site-packages/dbus/mainloop/pyqt6.abi3.so': No such file or directory
$ ls -l after/lib/python3.12/site-packages/dbus/mainloop/pyqt6.abi3.so
-r--r--r-- 1 root root 56600 Jan  1  1970 after/lib/python3.12/site-packages/dbus/mainloop/pyqt6.abi3.so
```
