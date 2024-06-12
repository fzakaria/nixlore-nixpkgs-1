From: "rhelmot" <rhelmot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/21] freebsd: various improvements and new packages
Date: Wed, 12 Jun 2024 07:10:08 +0000
Message-ID: <315176.c2162272828@nixpkgs.nixlore.dev>
In-Reply-To: <315176@nixpkgs.nixlore.dev>
References: <315176@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/315176#issuecomment-2162272828
X-GitHub-Login: rhelmot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks like this problem traces to the debug symbols.
```
< 1><0x0000050b>    DW_TAG_typedef
                      DW_AT_type                  <0x000004eb>
                      DW_AT_name                  ptrdiff_t
                      DW_AT_decl_file             0x00000002 /nix/store/90i7wmzlkv7rfgnd0ij2d78sy3s14bki-x86_64-unknown-freebsd-clang-wrapper-17.0.6/resource-root/include/stddef.h
                      DW_AT_decl_line             0x00000023
```
This seems moderately intentional, so I'm not sure what to do about this besides patching, but this seems like it might affect other derivations as well.
