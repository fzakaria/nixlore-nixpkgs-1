From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xwayland-run: init at 0.0.2
Date: Fri, 15 Dec 2023 01:56:06 +0000
Message-ID: <273453.r1783001866@nixpkgs.nixlore.dev>
In-Reply-To: <273453@nixpkgs.nixlore.dev>
References: <273453@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/273453#pullrequestreview-1783001866
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On a headless host i get no output and no side-effects when running a program:

```
$ /nix/store/798xf6snhdbyi7z7c8s3ism06mxq8fv2-xwayland-run-0.0.2/bin/xwfb-run touch foobar
$ test -f foobar || echo ":("
:(
```

In `strace` i can see it handling some error:

```
read(4, "# subprocess - Subprocesses with"..., 8192) = 8192
read(4, "PollSelector'):\n        _PopenSe"..., 8192) = 8192
read(4, "elf.returncode = returncode\n    "..., 8192) = 8192
read(4, ".\n\n    Prefer an implementation "..., 8192) = 8192
read(4, "      raise ValueError(\"The 'ext"..., 8192) = 8192
read(4, "subprocess exit status creates a"..., 8192) = 8192
read(4, "f _get_handles(self, stdin, stdo"..., 8192) = 8192
read(4, "ot executable:\n                 "..., 8192) = 8192
```

On a wayland gnome host i get no side-effects and the following error:
```
Failed to connect to the compositor!
```

When i run it in `cage` i get the following output, not sure if relevant:

```
$ cage results/xwayland-run/bin/xwfb-run touch asd
00:00:00.012 [EGL] command: eglQueryDmaBufModifiersEXT, error: EGL_BAD_PARAMETER (0x300c), message: "EGL_BAD_PARAMETER error: In eglQueryDmaBufModifiersEXT: Invalid format
"
00:00:00.012 [render/egl.c:661] Failed to query dmabuf number of modifiers
00:00:00.012 [EGL] command: eglQueryDmaBufModifiersEXT, error: EGL_BAD_PARAMETER (0x300c), message: "EGL_BAD_PARAMETER error: In eglQueryDmaBufModifiersEXT: Invalid format
"
00:00:00.012 [render/egl.c:661] Failed to query dmabuf number of modifiers
Failed to connect to the compositor!
```
