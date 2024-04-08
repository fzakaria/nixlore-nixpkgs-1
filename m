From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] thc-secure-delete: init at 3.1.1
Date: Mon, 08 Apr 2024 08:13:49 +0000
Message-ID: <302269.rc1555404084@nixpkgs.nixlore.dev>
In-Reply-To: <302269.patch.597b156b0166@nixpkgs.nixlore.dev>
References: <302269@nixpkgs.nixlore.dev> <302269.patch.597b156b0166@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/302269#discussion_r1555404084
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/th/thc-secure-delete/package.nix b/pkgs/by-name/th/thc-secure-delete/package.nix
> @@ -4,35 +4,39 @@
> [...]
> +  inherit version;
>  
>    src = fetchFromGitHub {
>      owner = "gordrs";
>      repo = "thc-secure-delete";
>      rev = finalAttrs.version;
> -    hash = "sha256-hvWuxFkzhOSCplPtyjRtn36bIk6KdPBcpr3lAmiAyfE=";
> +    sha256 = "hvWuxFkzhOSCplPtyjRtn36bIk6KdPBcpr3lAmiAyfE=";

Prefer `hash = ...` to `sha256 = ...` Both currently work, but the former will make it easier if the algorithm ever needs to change.

Since there could be different hashing algorithms in use, this make sense.

More info: https://nixos.org/manual/nixpkgs/stable/#fetchurl

> Nixpkgs contributors are currently recommended to use hash.
