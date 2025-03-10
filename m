From: "nikitax44" <nikitax44@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ecc-rs: use `set` instead of `prefix` in wrapper
Date: Mon, 10 Mar 2025 21:02:40 +0000
Message-ID: <388749.c2711821241@nixpkgs.nixlore.dev>
In-Reply-To: <388749@nixpkgs.nixlore.dev>
References: <388749@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/388749#issuecomment-2711821241
X-GitHub-Login: nikitax44
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I guess the `EUNOMIA_HOME` should be outside of scope of this pull request. `EUNOMIA_HOME` is fine as it is now.

Turns out, it's not.

> and we should probably add this test:
> 
> ```nix
> pkgs.runCommand "empty.bpf.o" {} ''
>   touch empty.bpf.c
>   ${pkgs.ecc}/bin/ecc-rs empty.bpf.c
>   cp empty.bpf.o $out
> '';
> ```
> 
> (does not work on current master)

works only if `EUNOMIA_HOME` is set (value does not matter)

for now I suggest just prepending `EUNOMIA_HOME` with an empty string.
