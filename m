From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] code-cursor: use generic vscode package builder
Date: Mon, 20 Oct 2025 13:50:59 +0000
Message-ID: <413785.rc2445086419@nixpkgs.nixlore.dev>
In-Reply-To: <413785.rc2138499766@nixpkgs.nixlore.dev>
References: <413785@nixpkgs.nixlore.dev> <413785.rc2138499766@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/413785#discussion_r2445086419
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -14408,6 +14408,12 @@ with pkgs;
>    vscodium-fhs = vscodium.fhs;
>    vscodium-fhsWithPackages = vscodium.fhsWithPackages;
>  
> +  code-cursor = callPackage ../by-name/co/code-cursor/package.nix {
> +    vscode-generic = ../applications/editors/vscode/generic.nix;

> Given that this is a stylistic thing

I heavily disagree. This suggestion was **not** stylistic. Using a `vscodeBinaryBuilder` is the right approach. The way you did it here is wrong, you *intentionally worked around the nixpkgs-vet linter telling you that by-name can't use paths going outside their own folder*.

This is not style, this is.. I don't even know what to say.

Please fix this ASAP.
