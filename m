From: "tejing1" <tejing1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] treewide: rewrite stateVersion docs (again), clean up some stateVersion usages (again)
Date: Sun, 29 Oct 2023 11:55:25 +0000
Message-ID: <263744.rc1375422655@nixpkgs.nixlore.dev>
In-Reply-To: <263744.rc1375422198@nixpkgs.nixlore.dev>
References: <263744@nixpkgs.nixlore.dev> <263744.rc1375422198@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/263744#discussion_r1375422655
X-GitHub-Login: tejing1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/installer/tools/tools.nix b/nixos/modules/installer/tools/tools.nix
> @@ -224,12 +224,22 @@ in
> [...]
> -        # this value at the release version of the first install of this system.
> -        # Before changing this value read the documentation for this option
> -        # (e.g. man configuration.nix or on https://nixos.org/nixos/options.html).
> +        # This option defines the first version of NixOS you have installed on this particular machine, and is
> +        # used to maintain compatibility with application data (e.g. databases) created on older NixOS versions.
> +        #
> +        # Most users should NEVER change this value after the initial install, for any reason,
> +        # even if you've upgraded your system.

It does, but I keep seeing people think "but release upgrades are special, right?", so I think it's best to avoid that misunderstanding. Also, given the values this option takes, people shouldn't think they needed to change it for normal updates anyway, after all, what would they be changing it to in that case?
