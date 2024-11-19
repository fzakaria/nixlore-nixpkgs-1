From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] swig: 4.2.1 -> 4.3.0
Date: Tue, 19 Nov 2024 09:05:25 +0000
Message-ID: <350118.c2485099566@nixpkgs.nixlore.dev>
In-Reply-To: <350118@nixpkgs.nixlore.dev>
References: <350118@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/350118#issuecomment-2485099566
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Bisect claims that bd565dc53d4b16def65154d7beb2635cb63294bd `swig: 4.2.1 -> 4.3.0` broke `libselinux` build in `staging` on `x86_64-linux` (a popular dependency) as:

```
$ nix build --no-link -f. libselinux -L
...
libselinux> selinuxswig_python_wrap.c: In function ‘_wrap_security_compute_user’:
libselinux> selinuxswig_python_wrap.c:11504:17: error: too few arguments to function ‘SWIG_Python_AppendOutput’
libselinux> 11504 |     resultobj = SWIG_Python_AppendOutput(resultobj, plist);
libselinux>       |                 ^~~~~~~~~~~~~~~~~~~~~~~~
libselinux> selinuxswig_python_wrap.c:1259:1: note: declared here
libselinux>  1259 | SWIG_Python_AppendOutput(PyObject* result, PyObject* obj, int is_void) {
libselinux>       | ^~~~~~~~~~~~~~~~~~~~~~~~
```
