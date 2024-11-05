From: "jpds" <jpds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tailspin: Patch the test binary path for the integration tests
Date: Tue, 05 Nov 2024 22:29:43 +0000
Message-ID: <353457.rc1830083242@nixpkgs.nixlore.dev>
In-Reply-To: <353457.rc1829263571@nixpkgs.nixlore.dev>
References: <353457@nixpkgs.nixlore.dev> <353457.rc1829263571@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/353457#discussion_r1830083242
X-GitHub-Login: jpds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ta/tailspin/package.nix b/pkgs/by-name/ta/tailspin/package.nix
> @@ -16,6 +16,11 @@ rustPlatform.buildRustPackage rec {
>  
>    cargoHash = "sha256-ohfza2ti7Ar/9TV/WoTL5g6CPaONrxtr7nW0qmLdB/8=";
>  
> +  postPatch = ''
> +    substituteInPlace tests/utils.rs --replace \

Fixed, thanks
