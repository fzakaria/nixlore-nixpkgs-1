From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lua-language-server: fix cross compiling
Date: Sun, 05 Jan 2025 11:05:00 +0000
Message-ID: <370992.c2571586872@nixpkgs.nixlore.dev>
In-Reply-To: <370992@nixpkgs.nixlore.dev>
References: <370992@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/370992#issuecomment-2571586872
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> built it for aarch64 and armv7l-hf successfully, but the result keeps an unwanted reference to `fmt` despite that being in `depsBuildBuild`.
> 
> ```
> $ nix path-info -r $(nix-build -A pkgsCross.aarch64-multiplatform.lua-language-server)
> /nix/store/xcqcgqazykf6s7fsn08k0blnh0wisdcl-libunistring-1.3
> /nix/store/34z2792zyd4ayl5186vx0s98ckdaccz9-libidn2-2.3.7
> /nix/store/acfkqzj5qrqs88a4a6ixnybbjxja663d-xgcc-14-20241116-libgcc
> /nix/store/65h17wjrrlsj2rj540igylrx7fqcd6vq-glibc-2.40-36
> /nix/store/17v0ywnr3akp85pvdi56gwl99ljv95kx-gcc-14-20241116-libgcc
> /nix/store/bpq1s72cw9qb2fs8mnmlw6hn2c7iy0ss-gcc-14-20241116-lib
> /nix/store/0k0kh6zhy1718x8fqgg9s3wc76ypcy0a-fmt-10.2.1
> /nix/store/f3zbfx3adk81h8n0f6b17ylcmjnchh29-libgcc-aarch64-unknown-linux-gnu-14-20241116
> /nix/store/9x4gjrafwgvljxjrr3383pw7mm6c84jm-glibc-aarch64-unknown-linux-gnu-2.40-36
> /nix/store/y19nn8bsgh8q03c3xd2jspmaqjyhhmky-bash-aarch64-unknown-linux-gnu-5.2p37
> /nix/store/4g91c3kgv0xqdbwy8mc267dmh58adwkx-lua-language-server-aarch64-unknown-linux-gnu-3.13.4
> ```

There were issues with darwin compilation related to `fmt`: https://github.com/NixOS/nixpkgs/issues/367960 (maybe make it darwin only?)
cc @paparodeo @khaneliman
