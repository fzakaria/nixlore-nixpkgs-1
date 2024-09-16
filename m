From: "orivej" <orivej@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] muse-sounds-manager: init at 1.1.0.587
Date: Mon, 16 Sep 2024 11:13:05 +0000
Message-ID: <341856.rc1760954587@nixpkgs.nixlore.dev>
In-Reply-To: <341856.rc1760071153@nixpkgs.nixlore.dev>
References: <341856@nixpkgs.nixlore.dev> <341856.rc1760071153@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/341856#discussion_r1760954587
X-GitHub-Login: orivej
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mu/muse-sounds-manager/package.nix b/pkgs/by-name/mu/muse-sounds-manager/package.nix
> @@ -0,0 +1,69 @@
> [...]
> +  libXi,
> +  libXrandr,
> +  libICE,
> +  libSM,
> +  openssl,
> +}:
> +
> +stdenv.mkDerivation rec {

These are tips for using the Nix language. It is useful to know that there is an alternative to `rec`, and the pitfalls of `with`, but how to write in Nix for Nixpkgs is a different matter that requires better judgement. Domen Kožar who has originally written these tips in 2020 ([with](https://github.com/NixOS/nix.dev/commit/ce7fab08c45e6bde32b2c0fc26c0efd9c8509e83) and [rec](https://github.com/NixOS/nix.dev/commit/8e89991c22c452d4f01e17df92074aa8d0afc809)) merges PRs both with and without `with` and `rec`, still uses `meta = with lib;` himself (in his last original contribution with `meta` [here](https://github.com/NixOS/nixpkgs/commit/5cf6feecdd96cc747955f68364c85e6489aee228#diff-4bebc245edc409b743120ae1827708b86f5bdeb6576c56558ac0ec416631f670R10)) and almost everyone writes derivations with `rec`.

I do not mean that this must remain as is, but it is the current consensus with respect to `rec`. (`meta = with lib` is still prevalent in `pkgs/by-name` - there are 2146 packages with `meta = with` against 1805 packages with `meta = {` - but I can convince myself to write `meta = {` in new packages.)
