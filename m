From: "nartsisss" <nartsisss@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] topiary: 0.3.0 -> 0.5.1
Date: Thu, 19 Dec 2024 18:01:38 +0000
Message-ID: <359145.c2555450110@nixpkgs.nixlore.dev>
In-Reply-To: <359145@nixpkgs.nixlore.dev>
References: <359145@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/359145#issuecomment-2555450110
X-GitHub-Login: nartsisss
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Niols 
Sorry for the wait.

> OK, apparently this architecture is configurable, but most probably it is little-endian. 

You're right
```
[nix-shell:~]$ python -c 'import sys; print(sys.byteorder)'
little
```

> @nartsisss> Are you happy to proceed with something in the lines of https://github.com/NixOS/nixpkgs/pull/359145#issuecomment-2545017512? I am otherwise happy to write it down, if you prefer.

It seems that `$out` can't be accessed in  `postBuild`?
```
find: '/nix/store/zp7arv77mym2rh8g66zrwqkhsa7qy0b5-topiary-0.5.1': No such file or directory
```
Also, I tried `$cargoDeps`:
```
mv: inter-device move failed: 'tmp' to '/nix/store/0x1q9clrbxsxbnf8pjx64nvyy76c393c-topiary-0.5.1-vendor/tree-sitter-ocaml-0.22.0/examples/dune/ci/setup-dkml/pc/setup-dkml-windows_x86_64.ps1'; unable to remove target: Permission denied
```
