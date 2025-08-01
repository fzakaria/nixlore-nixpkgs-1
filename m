From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/encrypted-dns-server: init
Date: Fri, 01 Aug 2025 06:44:15 +0000
Message-ID: <411530.rc2247115770@nixpkgs.nixlore.dev>
In-Reply-To: <411530.patch.c5488e952915@nixpkgs.nixlore.dev>
References: <411530@nixpkgs.nixlore.dev> <411530.patch.c5488e952915@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/411530#discussion_r2247115770
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/en/encrypted-dns-server/package.nix b/pkgs/by-name/en/encrypted-dns-server/package.nix
> @@ -30,6 +31,11 @@ rustPlatform.buildRustPackage rec {
>  
>    passthru.updateScript = nix-update-script { };
>  
> +  passthru.tests = {
> +    inherit (nixosTests) encrypted-dns-server;
> +    service = nixosTests.encrypted-dns-server;

Why 2 lines here? The first one is enough!
