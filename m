From: "r-vdp" <r-vdp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] flake: allow specifying the lib argument to nixosSystem
Date: Wed, 13 Dec 2023 16:30:43 +0000
Message-ID: <273942.rc1425605085@nixpkgs.nixlore.dev>
In-Reply-To: <273942.rc1425601398@nixpkgs.nixlore.dev>
References: <273942@nixpkgs.nixlore.dev> <273942.rc1425601398@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/273942#discussion_r1425605085
X-GitHub-Login: r-vdp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/flake.nix b/flake.nix
> @@ -21,12 +21,13 @@
> [...]
> +            {
> +              lib = final;
>                # Allow system to be set modularly in nixpkgs.system.
>                # We set it to null, to remove the "legacy" entrypoint's
>                # non-hermetic default.
>                system = null;
> -            }
> +            } // args

`final` here is the final lib, it's the argument of the function passed to the `lib.extend` call, so it's essentially the same as `self.lib`.
