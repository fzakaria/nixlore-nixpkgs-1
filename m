From: "cameronraysmith" <cameronraysmith@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] star: cleanup and enable other Unix platforms
Date: Thu, 03 Jul 2025 02:27:50 +0000
Message-ID: <420855.rc2181428073@nixpkgs.nixlore.dev>
In-Reply-To: <420855.patch.350b666a7332@nixpkgs.nixlore.dev>
References: <420855@nixpkgs.nixlore.dev> <420855.patch.350b666a7332@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/420855#discussion_r2181428073
X-GitHub-Login: cameronraysmith
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/st/star/package.nix b/pkgs/by-name/st/star/package.nix
> @@ -20,31 +24,48 @@ stdenv.mkDerivation rec {
> [...]
>    '';
>  
> +  passthru.tests.version = testers.testVersion {
> +    package = star;
> +    command = "STAR --version";
> +  };
> +
> +  passthru.updateScript = nix-update-script { };

https://github.com/NixOS/nixpkgs/blob/a2ff75328be8383feadb8a894b73f770f028531f/pkgs/README.md?plain=1#L867

Shall we create another issue to rename the package to `rna-star` to match repology and migrate the derivation to https://github.com/NixOS/nixpkgs/tree/master/pkgs/by-name/rn ?

https://repology.org/project/rna-star/versions

~~For now I added it to the list of tasks in~~ https://github.com/NixOS/nixpkgs/issues/420249#issue-3179231510 .

- https://github.com/NixOS/nixpkgs/issues/421968
