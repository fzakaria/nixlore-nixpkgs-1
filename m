From: "aMOPel" <aMOPel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] buildDenoPackage: init
Date: Thu, 10 Jul 2025 17:06:57 +0000
Message-ID: <419255.rc2198264651@nixpkgs.nixlore.dev>
In-Reply-To: <419255.patch.cbfb67f387f6@nixpkgs.nixlore.dev>
References: <419255@nixpkgs.nixlore.dev> <419255.patch.cbfb67f387f6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/419255#discussion_r2198264651
X-GitHub-Login: aMOPel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/de/deno/package.nix b/pkgs/by-name/de/deno/package.nix
> @@ -204,7 +204,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
>  
>    postInstall = ''
>      # Remove non-essential binaries like denort and test_server
> -    find $out/bin/* -not -name "deno" -delete
> +    find $out/bin/* -not -name "deno" -not -name "denort" -delete

> Deno already builds the denort binary but it's removed. The correct solution for us would probably have been to add an extra output & keep denort.

@06kellyjac is this what you meant in the previous PR?
