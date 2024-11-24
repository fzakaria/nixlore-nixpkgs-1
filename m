From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib/systems: ensure native `emulator` is a string
Date: Sun, 24 Nov 2024 17:29:46 +0000
Message-ID: <358507.rc1855498421@nixpkgs.nixlore.dev>
In-Reply-To: <358507.patch.2b1f3bb34262@nixpkgs.nixlore.dev>
References: <358507@nixpkgs.nixlore.dev> <358507.patch.2b1f3bb34262@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/358507#discussion_r1855498421
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/systems/default.nix b/lib/systems/default.nix
> @@ -283,7 +283,7 @@ let
>            # to an emulator program. That is, if an emulator requires additional
>            # arguments, a wrapper should be used.
>            if pkgs.stdenv.hostPlatform.canExecute final
> -          then pkgs.writeShellScript "exec" ''exec "$@"''
> +          then lib.getExe (pkgs.writeShellScriptBin "exec" ''exec "$@"'')

I guess more direct would be `"${pkgs.writeShellScript "exec" ''exec "$@"'}"`. Would probably make the intention clearer, but realistically no difference.
