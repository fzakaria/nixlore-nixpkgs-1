From: "therishidesai" <therishidesai@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/test-driver: add copy_to_tmp_dir to machines helper functions
Date: Sun, 09 Jun 2024 20:36:42 +0000
Message-ID: <317806.c2156780126@nixpkgs.nixlore.dev>
In-Reply-To: <317806@nixpkgs.nixlore.dev>
References: <317806@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/317806#issuecomment-2156780126
X-GitHub-Login: therishidesai
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Hi @therishidesai,
> 
> 
> 
> please help me understand how  it looks like when the `cp foo /tmp/shared/bla` workflow does not work for you.
> 
> 
> 
> A working example might look like this:
> 
> 
> 
> ```shell
> 
> $ cat test.nix 
> 
> let
> 
>   pkgs = import ./. {};
> 
> in
> 
> 
> 
> pkgs.testers.nixosTest {
> 
>   name = "test";
> 
> 
> 
>   nodes.machine = {};
> 
> 
> 
>   testScript = ''
> 
>       machine.wait_for_unit("multi-user.target")
> 
>       machine.succeed("echo hello > /tmp/shared/lol")
> 
>   '';
> 
> }
> 
> 
> 
> $ $(nix-build test.nix -A driver)/bin/nixos-test-driver -K
> 
> ...
> 
> $ cat /tmp/shared-xchg/lol 
> 
> hello
> 
> ```
> 
> 
> 
> For the usecase that you described this would suffice, wouldn't it?

You are correct. I had made a mistake when I tried this in the past. Thanks for the information. Going to close this PR.
