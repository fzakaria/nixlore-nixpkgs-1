From: "IldenH" <IldenH@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sway-scratch: init at 0.2.1
Date: Thu, 25 Jul 2024 17:19:26 +0000
Message-ID: <328416.rc1691855868@nixpkgs.nixlore.dev>
In-Reply-To: <328416.patch.9ba89a14d9ef@nixpkgs.nixlore.dev>
References: <328416@nixpkgs.nixlore.dev> <328416.patch.9ba89a14d9ef@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/328416#discussion_r1691855868
X-GitHub-Login: IldenH
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sw/sway-scratch/package.nix b/pkgs/by-name/sw/sway-scratch/package.nix
> @@ -0,0 +1,30 @@
> [...]
> +rustPlatform.buildRustPackage rec {
> +  pname = "sway-scratch";
> +  version = "0.2.1";
> +  src = fetchFromGitHub {
> +    owner = "aokellermann";
> +    repo = "sway-scratch";
> +    rev = "v${version}";
> +    hash = "sha256-wfwCg51Pfj4IGqOYK2Y/4If7PzZv9JHXewVWQDgbPko=";

Hash needs to follow revision.
`$ nix flake prefetch --json github:aokellermann/sway-scratch/v0.2.1`
```suggestion
    hash = "sha256-1N/33XtkEWamgQYNDyZgSSaaGD+2HtbseEpQgrAz3CU=";
```
Make sure to do the same for cargoHash.
