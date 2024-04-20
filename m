From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] podman-compose: 1.0.6 -> 1.1.0
Date: Sat, 20 Apr 2024 20:26:54 +0000
Message-ID: <305532.rc1573393108@nixpkgs.nixlore.dev>
In-Reply-To: <305532.patch.9c42b802baa3@nixpkgs.nixlore.dev>
References: <305532@nixpkgs.nixlore.dev> <305532.patch.9c42b802baa3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/305532#discussion_r1573393108
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/virtualization/podman-compose/default.nix b/pkgs/applications/virtualization/podman-compose/default.nix
> @@ -1,17 +1,24 @@
> [...]
> +  pyproject = true;
>  
>    src = fetchFromGitHub {
>      repo = "podman-compose";
>      owner = "containers";
>      rev = "v${version}";
> -    sha256 = "sha256-TsNM5xORqwWge+UCijKptwbAcIz1uZFN9BuIOl28vIU=";
> +    sha256 = "sha256-uNgzdLrnDIABtt0L2pvsil14esRzl0XcWohgf7Oksr8=";

Prefer `hash = ...` to `sha256 = ...` Both currently work, but the former will make it easier if the algorithm ever needs to change.

Since there could be different hashing algorithms in use, this make sense.

More info: https://nixos.org/manual/nixpkgs/stable/#fetchurl

> Nixpkgs contributors are currently recommended to use hash.
