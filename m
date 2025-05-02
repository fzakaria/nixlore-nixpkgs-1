From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ghostunnel: fix darwin build, skip included vendor directory
Date: Fri, 02 May 2025 15:18:00 +0000
Message-ID: <402420.rc2071766685@nixpkgs.nixlore.dev>
In-Reply-To: <402420.rc2063199493@nixpkgs.nixlore.dev>
References: <402420@nixpkgs.nixlore.dev> <402420.rc2063199493@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/402420#discussion_r2071766685
X-GitHub-Login: roberth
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

@yzx9 I gather that you're passionate about this, but many people don't care much about syntax-level issue, and giving them unnecessary and unrewarding work isn't really fair, but you could join existing efforts to decide, document and apply a code style.
If you're interested in improving your contributions to open source in general, I can recommend giving [Code review antipatterns by Simon Tatham](https://www.chiark.greenend.org.uk/~sgtatham/quasiblog/code-review-antipatterns/) a read (~10 minute).
