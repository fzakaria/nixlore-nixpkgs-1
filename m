From: "alexfmpe" <alexfmpe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskellPackages.bsb-http-chunked: fix test suite
Date: Sun, 02 Feb 2025 07:39:07 +0000
Message-ID: <378211.rc1938424622@nixpkgs.nixlore.dev>
In-Reply-To: <378211.rc1936925616@nixpkgs.nixlore.dev>
References: <378211@nixpkgs.nixlore.dev> <378211.rc1936925616@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/378211#discussion_r1938424622
X-GitHub-Login: alexfmpe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/configuration-common.nix b/pkgs/development/haskell-modules/configuration-common.nix
> @@ -3024,6 +3024,25 @@ self: super: {
> [...]
> +    (overrideSrc {
> +      src = pkgs.fetchFromGitHub {
> +        owner = "sjakobi";
> +        repo = "bsb-http-chunked";
> +        rev = "c0ecd72fe2beb1cf7de9340cc8b4a31045460532";
> +        hash = "sha256-+UDxfywXPjxPuFupcB8veyMYWVQCKha64me9HADtFGg=";
> +      };
> +    })

> is it much of an improvement?

Ah, I guess doing this via patch would warn us as soon as the hackage release had progressed?
Whereas the blanket override will stagnate a lot longer?
