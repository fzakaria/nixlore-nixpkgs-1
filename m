From: "yzx9" <yzx9@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ghostunnel: fix darwin build, skip included vendor directory
Date: Fri, 02 May 2025 15:22:07 +0000
Message-ID: <402420.rc2071772248@nixpkgs.nixlore.dev>
In-Reply-To: <402420.rc2063199493@nixpkgs.nixlore.dev>
References: <402420@nixpkgs.nixlore.dev> <402420.rc2063199493@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/402420#discussion_r2071772248
X-GitHub-Login: yzx9
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gh/ghostunnel/package.nix b/pkgs/by-name/gh/ghostunnel/package.nix
> @@ -17,29 +19,31 @@ buildGoModule rec {
> [...]
> +  checkFlags = [ "-skip=^Test(ImportDelete|Signer|Certificate)(RSA|ECDSA|EC)$" ];
>  
>    passthru.tests = {
>      nixos = nixosTests.ghostunnel;
>      podman = nixosTests.podman-tls-ghostunnel;
>    };
>  
>    meta = with lib; {

@roberth Thanks for the suggestion! I appreciate it, and I’ll definitely give it a read.
