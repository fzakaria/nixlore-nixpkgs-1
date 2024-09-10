From: "ereslibre" <ereslibre@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nvidia cdi container's glibc confilects with host glibc
Date: Tue, 10 Sep 2024 16:48:26 +0000
Message-ID: <338511.c2341470310@nixpkgs.nixlore.dev>
In-Reply-To: <338511@nixpkgs.nixlore.dev>
References: <338511@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/338511#issuecomment-2341470310
X-GitHub-Login: ereslibre
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Just to provide more context, it's possible to run the binaries within the container by setting the LD_LIBRARY_PATH accordingly:

- Rocky Linux

```
$ docker run -it --rm -e LD_LIBRARY_PATH=/lib:/lib64 --device=nvidia.com/gpu=all rockylinux:9
[root@afb04a4f10ba /]# 
```

- OpenSUSE Tumbleweed

```
❯ docker run --rm -it -e LD_LIBRARY_PATH=/lib:/lib64 --device=nvidia.com/gpu=all opensuse/tumbleweed:latest
c94469077005:/ #
```

Of course, with this setting, `nvidia-smi` explodes on both:

- Rocky Linux

```
❯ docker run -it --rm -e LD_LIBRARY_PATH=/lib:/lib64 --device=nvidia.com/gpu=all rockylinux:9
[root@cd19e930ee9a /]# nvidia-smi
*** stack smashing detected ***: terminated
Aborted (core dumped)
```

- OpenSUSE Tumbleweed

```
❯ docker run --rm -it -e LD_LIBRARY_PATH=/lib:/lib64 --device=nvidia.com/gpu=all opensuse/tumbleweed:latest bash
c1afdbe56869:/ # nvidia-smi
Floating point exception (core dumped)
```

I don't have a good strategy right now to handle this case. If you happen to have any idea I'd be glad to know!
