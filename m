From: "krtab" <krtab@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] agnos: init at 0.1.0, nixos/agnos: init
Date: Sun, 27 Oct 2024 22:41:23 +0000
Message-ID: <351678.c2440202020@nixpkgs.nixlore.dev>
In-Reply-To: <351678@nixpkgs.nixlore.dev>
References: <351678@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/351678#issuecomment-2440202020
X-GitHub-Login: krtab
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks a lot for working on this! I am no nix expert, so I can merely say that I am impressed and happy with how you have integrated configuration and testing in the package.

For testing, you can have a look at the docker based infrastructure I am using here: https://github.com/krtab/agnos/tree/23590e3d2261169c3426ad6d4b9562772da8b454/test-docker. I am not too happy with it and was in the process of moving it to nix but the pebble and agnos conf can perhaps be reused here. (The bind9 is not used, I should delete it).

Also, the repo has a bunch of things that are not needed to build agnos itself, so if you want to be extra pedantic you can either pull the crate from crates io (but then you don't get the systemd units and test confs) or build an include list like the one I made in https://github.com/krtab/agnos/pull/59/commits/0358d4f9e2d9ed00747c3616c9f7836c957ce6f8. The biggest culprit in terms of size is the resources folder though so you can just exclude that if you're not building the doc.

In any case, please let me know if you need things upstream to help with the packaging effort, and thanks again.
