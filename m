From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos-option: rewrite as a nix script
Date: Mon, 17 Jun 2024 19:10:43 +0000
Message-ID: <313497.rc1643322290@nixpkgs.nixlore.dev>
In-Reply-To: <313497.patch.1923fac7d0f1@nixpkgs.nixlore.dev>
References: <313497@nixpkgs.nixlore.dev> <313497.patch.1923fac7d0f1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/313497#discussion_r1643322290
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/nix/nixos-option/default.nix b/pkgs/tools/nix/nixos-option/default.nix
> @@ -1,38 +1,38 @@
> [...]
> +, substitute
>  , installShellFiles
>  , nix
> +, jq
>  }:
>  
> -stdenv.mkDerivation {
> +substitute {

Using `writeShellApplication` appears to be how you get `shellcheck` as a `checkPhase`. It could also put `nix` and `jq` into your runtime environment, if you so choose, and would obviate `runtimeShell`.

When I ran it against this wrapper script, there were no issues detected.
