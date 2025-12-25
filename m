From: "boltlessengineer" <boltlessengineer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jpm: fix incorrect config paths by referencing janet store path
Date: Thu, 25 Dec 2025 08:00:27 +0000
Message-ID: <414808.rc2646701743@nixpkgs.nixlore.dev>
In-Reply-To: <414808.rc2641212723@nixpkgs.nixlore.dev>
References: <414808@nixpkgs.nixlore.dev> <414808.rc2641212723@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/414808#discussion_r2646701743
X-GitHub-Login: boltlessengineer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/janet/jpm.nix b/pkgs/development/interpreters/janet/jpm.nix
> @@ -48,13 +48,18 @@ stdenv.mkDerivation rec {
>  
>      janet bootstrap.janet configs/${platformFile}
>  
> +    # patch default config to use janet's path instead of jpm itself
> +    substituteInPlace $out/lib/janet/jpm/default-config.janet \
> +      --replace $out ${janet}

Thank you for the review! applied.
