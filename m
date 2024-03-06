From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] wivrn: init at 0.12
Date: Wed, 06 Mar 2024 23:02:04 +0000
Message-ID: <293058.c1982002225@nixpkgs.nixlore.dev>
In-Reply-To: <293058@nixpkgs.nixlore.dev>
References: <293058@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/293058#issuecomment-1982002225
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> WIVRN_USE_NVENC is set to false until I can figure out this build error: /nix/store/p0p56gzz837fgmfd7lyisghcd7x2fdlc-binutils-2.40/bin/ld: cannot find -lnvidia-encode: No such file or directory

Looks like it comes with the nvidia driver, not sure why are they trying to link it at build time. I wonder if nvidia distributes the "stub" libraries for nvenc

```
❯ ls /run/opengl-driver/lib/libnvidia-encode.so.550.54.14  -l
lrwxrwxrwx 4 root root 105 Jan  1  1970 /run/opengl-driver/lib/libnvidia-encode.so.550.54.14 -> /nix/store/b0cwmgcn3qiziwcqsfmf6frpfll8nx6l-nvidia-x11-550.54.14-6.1.80/lib/libnvidia-encode.so.550.54.14
```
