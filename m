From: "eljamm" <eljamm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vimPlugins.cord-nvim: init at 2024-07-19
Date: Sun, 21 Jul 2024 16:54:46 +0000
Message-ID: <319576.rc1685777411@nixpkgs.nixlore.dev>
In-Reply-To: <319576.patch.0a6d5bcaa842@nixpkgs.nixlore.dev>
References: <319576@nixpkgs.nixlore.dev> <319576.patch.0a6d5bcaa842@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/319576#discussion_r1685777411
X-GitHub-Login: eljamm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/vim/plugins/overrides.nix b/pkgs/applications/editors/vim/plugins/overrides.nix
> @@ -545,6 +545,60 @@
> [...]
> +      version = "2024-07-19";
> +      src = fetchFromGitHub {
> +        owner = "vyfor";
> +        repo = "cord.nvim";
> +        rev = "cd97c25320fb0a672b11bcd95d8332bb3088ecce";
> +        hash = "sha256-66NtKteM1mvHP5wAU4e9JbsF+bq91lmCDcTh/6RPhoo=";
> +      };
> +      rustPackage = rustPlatform.buildRustPackage {

We can define the extention here and re-use it in the derivation.

```suggestion
      extension = if stdenv.isDarwin then "dylib" else "so";
      rustPackage = rustPlatform.buildRustPackage {
```
