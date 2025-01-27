From: "ToyVo" <ToyVo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dioxus-cli: 0.6.0 -> 0.6.2
Date: Mon, 27 Jan 2025 22:34:07 +0000
Message-ID: <375874.c2617039456@nixpkgs.nixlore.dev>
In-Reply-To: <375874@nixpkgs.nixlore.dev>
References: <375874@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/375874#issuecomment-2617039456
X-GitHub-Login: ToyVo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> After upgrading my flake to 0.6.2 from this PR, I can no longer build the flake:
> 
> ```
>   48.413s ERROR err=Other(Failed to write main executable
> 
> Caused by:
>     0: I/O Error: No such file or directory (os error 2)
>     1: No such file or directory (os error 2)) 
>   48.414s ERROR err=Other(Failed to write main executable
> 
> Caused by:
>     0: I/O Error: No such file or directory (os error 2)
>     1: No such file or directory (os error 2)) 
> ```
> 
> Wonder if I am doing something stupid. But unfortunately those messages are remarkably unhelpful.
> 
> Will continue to investigate.

Same, wasm-opt is from binaryen but even when its in my $PATH in the buildphase I get this error
```
  99.439s  INFO Compiling [210/229]: dioxus_fullstack
  99.472s  INFO Compiling [211/229]: dioxus_web
  99.484s  INFO Compiling [212/229]: dioxus
 100.404s  INFO Bundling app...
 100.405s  INFO Running wasm-bindgen...
 100.466s  INFO Running optimization with wasm-opt... 
 100.467s ERROR err=Other(Failed to write main executable

Caused by:
    0: I/O Error: No such file or directory (os error 2)
    1: No such file or directory (os error 2)) 
 100.467s ERROR err=Other(Failed to write main executable
```
