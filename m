From: "dtomvan" <dtomvan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] evcxr: 0.17.0 -> 0.19.0
Date: Wed, 14 May 2025 17:48:59 +0000
Message-ID: <402167.c2881058728@nixpkgs.nixlore.dev>
In-Reply-To: <402167@nixpkgs.nixlore.dev>
References: <402167@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/402167#issuecomment-2881058728
X-GitHub-Login: dtomvan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't have problems with unwrapped `evcxr` anyways:
```ShellSession
$ nix-info
system: "x86_64-linux", multi-user?: yes, version: nix-env (Nix) 2.28.3, nixpkgs: /nix/store/ccfwxygjrarahgfv5865x2f828sjr5h0-source
$ nix-shell -p rustc cargo
$ nix-build '<nixpkgs> -A evcxr
$ ./result/bin/.evcxr-wrapped
Welcome to evcxr. For help, type :help
>> let a = true;
>> :linker mold
linker: mold

>> println!("Hello, World!");
Error running 'cargo rustc': No such file or directory (os error 2)
>> :linker system
linker: system

>> println!("Hello, World!");
Hello, World!
>>
```
I made a PR, that sets a `withMold` option, which is `stdenv.hostPlatform.isLinux` by default. I think that solves it just fine. #407087
