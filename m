From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/userborn: explictly check that stage1 systemd is enabled
Date: Fri, 04 Oct 2024 11:04:58 +0000
Message-ID: <346402.rc1787552534@nixpkgs.nixlore.dev>
In-Reply-To: <346402.patch.15999cc444f7@nixpkgs.nixlore.dev>
References: <346402@nixpkgs.nixlore.dev> <346402.patch.15999cc444f7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/346402#discussion_r1787552534
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/userborn.nix b/nixos/tests/userborn.nix
> @@ -22,6 +22,7 @@ in
>  
>    nodes.machine = {
>      services.userborn.enable = true;
> +    boot.initrd.systemd.enable = true;

This was the only test that didn't had initrd.systemd enabled. However as in my motivation it's unclear how other services that currently rely on activation scripts can depend on the service being run. It would introduce some additional complexity to support both systemd stage1 + userborn vs. only userborn. Since we hopefully can eventually can get rid of scripted stage1, this seems the more maintainable solution.
