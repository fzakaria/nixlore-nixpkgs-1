From: "kirillrdy" <kirillrdy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nyxt: 3.10.0 -> 3.11.0
Date: Tue, 09 Jan 2024 23:44:12 +0000
Message-ID: <279792.rc1446731320@nixpkgs.nixlore.dev>
In-Reply-To: <279792.rc1445955221@nixpkgs.nixlore.dev>
References: <279792@nixpkgs.nixlore.dev> <279792.rc1445955221@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/279792#discussion_r1446731320
X-GitHub-Login: kirillrdy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/lisp-modules/packages.nix b/pkgs/development/lisp-modules/packages.nix
> @@ -232,13 +232,13 @@ let
> [...]
>  
>      src = pkgs.fetchFromGitHub {
>        owner = "atlas-engineer";
>        repo = "prompter";
> -      rev = version;
> -      sha256 = "sha256-A9gIUBj0oUDFGR5aqHz+tdNR6t03LPMrx0n9qM3ACwE=";
> +      rev = "7890ed5d02e70aba01ceb964c6ee4f40776e7dc0";
> +      sha256 = "sha256-rRKtpSKAqfzvnlC3NQ4840RrlbBUpI4V6uX6p5hRJWQ=";

```
[kirillvr@osaka:~/nixpkgs/pkgs/development/lisp-modules]$ 
rg 'hash =' packages.nix  | wc -l
15

rg 'sha256 =' packages.nix  | wc -l
26
```

right now nixpkgs is gradually migrating towards using `hash`, eg when line is changed in PR and it using SRI notation, might as well change attribute name.

but I will leave it up to you to decide, At some point I might try a tree wide migration :-)
