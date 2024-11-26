From: "matthiasbeyer" <matthiasbeyer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nickel: 1.8.1 -> 1.9.0
Date: Tue, 26 Nov 2024 07:53:01 +0000
Message-ID: <358879.rc1857980752@nixpkgs.nixlore.dev>
In-Reply-To: <358879.patch.5c182f857e5f@nixpkgs.nixlore.dev>
References: <358879@nixpkgs.nixlore.dev> <358879.patch.5c182f857e5f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/358879#discussion_r1857980752
X-GitHub-Login: matthiasbeyer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ni/nickel/package.nix b/pkgs/by-name/ni/nickel/package.nix
> @@ -26,6 +26,10 @@ rustPlatform.buildRustPackage rec {
>  
>    outputs = [ "out" "nls" ];
>  
> +  preBuild = ''
> +    sed -i 's/dep:comrak/comrak/' core/Cargo.toml
> +  '';
> +

Not sure why this is needed... maybe a comment would help here?
