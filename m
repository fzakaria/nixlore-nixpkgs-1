From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cbmc: 6.0.1 -> 6.4.0
Date: Sun, 24 Nov 2024 15:18:08 +0000
Message-ID: <355122.rc1855473621@nixpkgs.nixlore.dev>
In-Reply-To: <355122.patch.0d7132079700@nixpkgs.nixlore.dev>
References: <355122@nixpkgs.nixlore.dev> <355122.patch.0d7132079700@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/355122#discussion_r1855473621
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/cb/cbmc/package.nix b/pkgs/by-name/cb/cbmc/package.nix
> @@ -10,19 +10,36 @@
> [...]
>  
>    src = fetchFromGitHub {
>      owner = "diffblue";
> -    repo = pname;
> -    rev = "${pname}-${version}";
> -    sha256 = "sha256-7syRpCNL7TRZoJaNrmAdahNy7IyovyniYyOwD/lzhuw=";
> +    repo = "cbmc";
> +    rev = "cbmc-${finalAttrs.version}";

-> `rev = "refs/tags/cbmc-${finalAttrs.version}";` (to prevent branch/tag mismatch).
