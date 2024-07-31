From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] systemd: 256.2 -> 256.4, bootctl update regression fix
Date: Wed, 31 Jul 2024 02:11:46 +0000
Message-ID: <331186.rc1697803593@nixpkgs.nixlore.dev>
In-Reply-To: <331186.patch.89700ef3d9db@nixpkgs.nixlore.dev>
References: <331186@nixpkgs.nixlore.dev> <331186.patch.89700ef3d9db@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/331186#discussion_r1697803593
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/systemd/default.nix b/pkgs/os-specific/linux/systemd/default.nix
> @@ -231,17 +231,11 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
> -
> -    # https://github.com/systemd/systemd/pull/33400
> -    (fetchpatch {
> -      url = "https://github.com/systemd/systemd/compare/051d462b42fe6c27824046c15cd3c84fa5afe05b..5e2d802c018f0b6d5dd58745f64d6958fa261096.patch";
> -      hash = "sha256-drGAnx+ECixOjIP0DUSbCG/emUgoVips9WQL5ny3NKQ=";
> +    # https://github.com/systemd/systemd/issues/33392
> +    (fetchpatch2 {
> +      url = "https://github.com/systemd/systemd/commit/f8b02a56febf14adf2474875a1b6625f1f346a6f.patch";

```suggestion
      url = "https://github.com/systemd/systemd/commit/f8b02a56febf14adf2474875a1b6625f1f346a6f.patch?full_index=1";
```

(and hash ofc would change)

ref https://github.com/NixOS/nixpkgs/issues/257446#issuecomment-1736563091
