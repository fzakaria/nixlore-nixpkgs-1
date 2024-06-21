From: "liclac" <liclac@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nix-web: 0.3.0 -> 0.4.2
Date: Fri, 21 Jun 2024 20:13:14 +0000
Message-ID: <321563.c2183390629@nixpkgs.nixlore.dev>
In-Reply-To: <321563@nixpkgs.nixlore.dev>
References: <321563@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/321563#issuecomment-2183390629
X-GitHub-Login: liclac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Does not compile on `aarch64-darwin`, perhaps we can remove it from `platforms.unix` until it is fixed?
> 
> ```
>        >   = note: ld: framework not found SystemConfiguration
>        >           clang-16: error: linker command failed with exit code 1 (use -v to see invocation)
>        >
>        >
>        > error: could not compile `nix-web` (bin "nix-web") due to 1 previous error
> ```

I'll do you one better and see if I can fix it. I added a dependency on `SystemConfiguration.framework` on Darwin, does that work for you? I don't have any Darwin machines to test it on myself, but nothing else about the software _should_ be Linux specific.
