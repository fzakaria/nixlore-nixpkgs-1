From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] flake: allow specifying the lib argument to nixosSystem
Date: Wed, 13 Dec 2023 16:27:47 +0000
Message-ID: <273942.rc1425601398@nixpkgs.nixlore.dev>
In-Reply-To: <273942.patch.47d6b21930a6@nixpkgs.nixlore.dev>
References: <273942@nixpkgs.nixlore.dev> <273942.patch.47d6b21930a6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/273942#discussion_r1425601398
X-GitHub-Login: infinisil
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

Why would `lib = final` work? This would set it to the entire flakes output.
