From: "oddlama" <oddlama@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] orca-slicer: 2.0.0 -> 2.1.1
Date: Tue, 16 Jul 2024 13:52:00 +0000
Message-ID: <324086.c2230950441@nixpkgs.nixlore.dev>
In-Reply-To: <324086@nixpkgs.nixlore.dev>
References: <324086@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/324086#issuecomment-2230950441
X-GitHub-Login: oddlama
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

When I try to start it with gdb, it prints `Failed to get GBM device` a hundred times and works without crashing. When I try to start it normally it crashes. And for some reason the coredump doesn't have a lot of information about the true cause:

```
#0  0x0000000000000000 in ??? ()
#1  0x00007fe93d7b461c in ??? () at /nix/store/gyl7pz5wh7bqh3v8icva2b0790gbxj54-nvidia-x11-555.58.02-6.8.12/lib/libnvidia-tls.so.555.58.02
#2  0x00007ffdd8303730 in ??? ()
#3  0x0000000000000000 in ??? ()
```

Maybe the stack was corrupted.
