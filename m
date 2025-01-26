From: "jfly" <jfly@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] WIP: implement a secret vars store in nixpkgs
Date: Sun, 26 Jan 2025 10:47:04 +0000
Message-ID: <370444.rc1929717017@nixpkgs.nixlore.dev>
In-Reply-To: <370444.patch.e8a6fef87516@nixpkgs.nixlore.dev>
References: <370444@nixpkgs.nixlore.dev> <370444.patch.e8a6fef87516@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/370444#discussion_r1929717017
X-GitHub-Login: jfly
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/vars/options.nix b/nixos/modules/system/vars/options.nix
> @@ -0,0 +1,184 @@
> [...]
> +                      ];
> +                      default = "line";
> +                    };
> +                  };
> +                })
> +              );
> +            };
> +            runtimeInputs = lib.mkOption {

nit (feel free to not make any change here): This option smells a bit off to me: nix makes it so easy for people to build their own scripts/binaries with all their own dependencies: why are we doing this for them?

Is this just to make things a little more ergonomic for users? For example, this might save people from an extra layer or two of indentation that would be introduced by using a trivial builder (such as `writerShellApplication`).
