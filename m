From: "Zaczero" <Zaczero@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] postgresql_18: init at 18beta1
Date: Thu, 03 Jul 2025 10:00:57 +0000
Message-ID: <411958.c3031664056@nixpkgs.nixlore.dev>
In-Reply-To: <411958@nixpkgs.nixlore.dev>
References: <411958@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/411958#issuecomment-3031664056
X-GitHub-Login: Zaczero
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Unsurprisingly, I have `ok 223 + numa 51 ms`.
> 
> So maybe this needs hardware support? Or could it be Sandbox related?
> 
> I'm running:
> 
> ```
>  - system: `"x86_64-linux"`
>  - host os: `Linux 6.12.34, NixOS, 25.11 (Xantusia), 25.11.20250701.d31a91c`
>  - multi-user?: `yes`
>  - sandbox: `yes`
>  - version: `nix-env (Lix, like Nix) 2.91.3
> System type: x86_64-linux
> Additional system types: i686-linux, x86_64-v1-linux, x86_64-v2-linux, x86_64-v3-linux
> ```
> 
> And I have this:
> 
> ```
> # numactl --hardware
> available: 1 nodes (0)
> node 0 cpus: 0 1 2 3 4 5 6 7 8 9 10 11 12 13 14 15 16 17 18 19 20 21 22 23 24 25 26 27 28 29 30 31
> node 0 size: 128727 MB
> node 0 free: 16791 MB
> node distances:
> node   0
>   0:  10
> ```

Build works for me too and I have:

```
> numactl --hardware
available: 1 nodes (0)
node 0 cpus: 0 1 2 3 4 5 6 7 8 9 10 11 12 13 14 15 16 17 18 19 20 21 22 23 24 25 26 27 28 29 30 31
node 0 size: 128732 MB
node 0 free: 78283 MB
node distances:
node   0 
  0:  10
```
