From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] neomutt: 20230517 -> 20231103
Date: Thu, 09 Nov 2023 15:30:47 +0000
Message-ID: <262271.c1804052577@nixpkgs.nixlore.dev>
In-Reply-To: <262271@nixpkgs.nixlore.dev>
References: <262271@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/262271#issuecomment-1804052577
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I agree although I'd be curious to know what's your argument against clang - IMO it's the better compiler ;) Anyway here's the failure:

Well, you have to bring all the closure size of Clang and NixOS is not really a LLVM distribution but more a GCC distribution.

> 
> ```
> Test test_attr_colors...                        [ FAILED ]
>   Case Common setup:
>     attr.c:102: Check memcmp(&ac, &ac_copy, sizeof(ac_copy)) == 0... failed
> ```
> 
> and [this](https://github.com/neomutt/neomutt/blob/ca3b28c4c3cbddd46aa0393e54e561531c73e1c9/test/color/attr.c#L102) is the test case. I don't see why this could possibly fail, but it does when run in the context of `nix build`. If I run the tests with gcc outside of `nix build`, they pass. Maybe some compiler optimization?

Gotcha.
