From: "SigmaSquadron" <SigmaSquadron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] citrix-workspace: 24.5.0.76 -> 24.8.0.98
Date: Mon, 02 Dec 2024 16:31:30 +0000
Message-ID: <360106.rc1866170338@nixpkgs.nixlore.dev>
In-Reply-To: <360106.rc1866165302@nixpkgs.nixlore.dev>
References: <360106@nixpkgs.nixlore.dev> <360106.rc1866165302@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/360106#discussion_r1866170338
X-GitHub-Login: SigmaSquadron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/remote/citrix-workspace/generic.nix b/pkgs/applications/networking/remote/citrix-workspace/generic.nix
> @@ -29,7 +29,7 @@ let
>      paths = [ opencv4 ];
>      postBuild = ''
>        for so in ${opencv4}/lib/*.so; do
> -        ln -s "$so" $out/lib/$(basename "$so").407
> +        ln -s "$so" $out/lib/$(basename "$so").410

Personally I'd delete this entire package and start anew with supporting just the latest version :)

I too [wanted to maintain four different versions](https://github.com/NixOS/nixpkgs/pull/324693) of an unmaintained package, but I was lucky enough to have others [convince](https://github.com/NixOS/nixpkgs/pull/340609) [me](https://github.com/NixOS/nixpkgs/pull/345192/commits/0eaec9f2f3b87ebbae89ec0ee71679c81bf50637) [that](https://github.com/NixOS/nixpkgs/pull/345192/commits/64cc613a0fd177176e02f9f10f831ef1c2268ce4)'s a *terrible* idea.

If you don't want to do that yet, then `|| true` works.
