From: "imrying" <imrying@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] dlang dstep: init at 1.0.4
Date: Thu, 28 Mar 2024 20:42:35 +0000
Message-ID: <299797.c2026081292@nixpkgs.nixlore.dev>
In-Reply-To: <299797@nixpkgs.nixlore.dev>
References: <299797@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/299797#issuecomment-2026081292
X-GitHub-Login: imrying
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > I packaged the binary from releases since they are statically linked, and the configuration flow does not allow for easily updating to nix-style due to linker flags have to being set. If possible I think we could generate the linker_flags.txt manually and use this. Let me know if it is okay to package the binaries directly :-).
> 
> yes building from source would be more preferable. What is this linker_flags.txt you are referring to? I found no mention of this file in the github repo of dstep. I only see in the readme that you need to run configure to the path where libclang lives:
> 
> ```
> $ ./configure --llvm-path /usr/lib/llvm-4.0
> ```
> 
> so
> 
> ```
> configurePhase = ''
> ./configure --llvm-path ${clang.cc.lib}/lib
> '';
> ```
> 
> probably works.

Will give it a try tommorow
