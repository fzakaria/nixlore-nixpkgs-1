From: "mfrischknecht" <mfrischknecht@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ustream-ssl-wolfssl: add missing openssl dependency
Date: Sat, 23 Dec 2023 19:22:08 +0000
Message-ID: <276145.c1868355506@nixpkgs.nixlore.dev>
In-Reply-To: <276145@nixpkgs.nixlore.dev>
References: <276145@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/276145#issuecomment-1868355506
X-GitHub-Login: mfrischknecht
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@mkg20001

> @mfrischknecht Another idea is making ssl_implementation a list and then using (head ssl_implementation).pname instead of ssl_implementation.pname and buildInputs = ssl_implementation
> 
> This would make it easily expandable. But I'm not sure if it fits the style of nixpkgs.

Thank you for your help :)

I actually tried something like this, but the `preConfigure` phase actually contains [logic that would stop working without a similarly complex refactoring](https://github.com/NixOS/nixpkgs/blob/57cea6b6fdde7258a9610dc41f229d9388b002fb/pkgs/development/libraries/ustream-ssl/default.nix#L17) if `ssl_implementation` were a list of packages:

```nix
  preConfigure = ''
    sed -r \
# ...
        -e "s|^  FIND_LIBRARY\((.+)\)|  FIND_LIBRARY\(\1 HINTS ${if ssl_implementation ? lib then ssl_implementation.lib else ssl_implementation.out}\)|g" \
        -i CMakeLists.txt
  '';
```

But following your thought, I could imagine introducing e.g. an argument like `additional_buildInputs ? [ ]` to the function and then passing `openssl` in from the callsite like this (see https://github.com/mfrischknecht/nixpkgs/commit/982c21722a3aa69b18f01252642425caeb008777 for a working example):

```nix
ustream-ssl-wolfssl = callPackage ../development/libraries/ustream-ssl { ssl_implementation = wolfssl; additional_buildInputs = [ openssl ]; };
```

https://github.com/mfrischknecht/nixpkgs/commit/982c21722a3aa69b18f01252642425caeb008777 also shows that with this approach, the change is indeed much simpler -- but at the same time, this goes somewhat against my instincts on information hiding; my gut tells me that `ustream-ssl` needing `openssl` when built against `wolfssl` is an implementation detail a larger scope shouldn't really be concerned about, and adding the argument basically distributes this logic over more files.

But then again, I don't know what an idiomatic Nixpkgs solution would look like ¯\_(ツ)_/¯.

What do you think, should I switch the PR to the version with the additional parameter?
