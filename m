From: "CobaltCause" <CobaltCause@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kanidm: 1.2.0 -> 1.2.1
Date: Sat, 18 May 2024 20:55:16 +0000
Message-ID: <312699.c2119000748@nixpkgs.nixlore.dev>
In-Reply-To: <312699@nixpkgs.nixlore.dev>
References: <312699@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/312699#issuecomment-2119000748
X-GitHub-Login: CobaltCause
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@K900 [says](https://matrix.to/#/!kjdutkOsheZdjqYmqp:nixos.org/$3BaTLlAbwZdH8_SC5tsMmsybaiaPU9RGiUP9rAqGrV4?via=lossy.network&via=matrix.org&via=nixos.dev):

> > `server # [    6.591157] (kanidmd)[802]: kanidm.service: Failed to set up mount namespacing: /ofborg/checkout/repo/38dca4e3aa6bca43ea96d2fcc04e8229/builder/ofborg-evaluator-4/nixos/tests/common/acme/server: No such file or directory
13:46`
>
> I think it's leaking impure paths into the test somehow???

I'm guessing this path is supposed to refer to https://github.com/NixOS/nixpkgs/tree/8ee3dcb13c44ec3d72c338a504b08669a0e832f4/nixos/tests/common/acme/server because of this:

https://github.com/NixOS/nixpkgs/blob/8ee3dcb13c44ec3d72c338a504b08669a0e832f4/nixos/tests/kanidm.nix#L3

I have no idea how this could fail; this doesn't seem like an impurity to me...
