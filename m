From: "Zaczero" <Zaczero@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] code-cursor: use generic vscode package builder
Date: Thu, 12 Jun 2025 08:18:37 +0000
Message-ID: <413785.rc2142031981@nixpkgs.nixlore.dev>
In-Reply-To: <413785.rc2138499766@nixpkgs.nixlore.dev>
References: <413785@nixpkgs.nixlore.dev> <413785.rc2138499766@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/413785#discussion_r2142031981
X-GitHub-Login: Zaczero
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

Given that this is a stylistic thing, I would prefer to keep this PR about simply switching to the generic builder and making that improvement in the next PR. This way the PRs are also more atomic. I don't want to unnecessarily broaden the work scope of this PR, especially when some people have already made their reviews and given their opinions.
