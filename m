From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] rustc: add a compiler wrapper
Date: Mon, 20 Nov 2023 19:01:31 +0000
Message-ID: <267876.rc1399621804@nixpkgs.nixlore.dev>
In-Reply-To: <267876.rc1396308200@nixpkgs.nixlore.dev>
References: <267876@nixpkgs.nixlore.dev> <267876.rc1396308200@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/267876#discussion_r1399621804
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/rust/rustc-wrapper/default.nix b/pkgs/build-support/rust/rustc-wrapper/default.nix
> @@ -0,0 +1,30 @@
> [...]
> +    description = "${rustc.meta.description} (wrapper script)";
> +    priority = 10;
> +  };
> +} ''
> +  mkdir -p $out/bin
> +  ln -s ${rustc}/bin/* $out/bin
> +  rm $out/bin/rustc
> +  substituteAll ${./rustc-wrapper.sh} $out/bin/rustc

@alyssais, shellcheck is *the problem*, not the solution:

https://github.com/NixOS/nixpkgs/blob/5d08323dda0c24cd49594d3ff8bac9810c3620be/pkgs/build-support/cc-wrapper/cc-wrapper.sh#L11-L15 

In addition, `nixpkgs/**/foo.sh` encourages people to stash important data in `nix-support/`, which makes these data inaccessible to Nix expressions -- you can pass things from Nix to bash, but you can't pass things from bash to Nix.

As soon as some upstream dependency starts putting its data in bashworld instead of Nixworld, it forces all of its *downstream* dependencies to do the same thing.  `cc-wrapper` is the worst offender:

https://github.com/NixOS/nixpkgs/blob/cdfc4c54b2339ee8b4bd721a3dd9ec3dbbe9c0d3/pkgs/build-support/cc-wrapper/setup-hook.sh#L96-L99

This is why we have such a mess of "hooks" all over the place.

Putting raw shell scripts in nixpkgs is fine for packages that have few or no dependencies.  `rustc-wrapper` does not fall into that category.
