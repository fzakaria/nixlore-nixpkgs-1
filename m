From: "Zaczero" <Zaczero@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] code-cursor: use generic vscode package builder
Date: Thu, 12 Jun 2025 05:55:03 +0000
Message-ID: <413785.rc2141773986@nixpkgs.nixlore.dev>
In-Reply-To: <413785.rc2138499766@nixpkgs.nixlore.dev>
References: <413785@nixpkgs.nixlore.dev> <413785.rc2138499766@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/413785#discussion_r2141773986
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

If I understand this correctly, we basically want to expose the **vscodeBinaryBuilder** utility so that it can be used by any package in nixpkgs, so no `vscode-generic = ...` is needed.

By separate commit, I assume you mean a separate PR.

I may do that after I am done with this PR. I'll note that down, but no promises. Any tips on how to approach that? If not, I'll simply see how other nixpkgs utilities are made.
