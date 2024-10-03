From: "reckenrode" <reckenrode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] darwin: change the SDK pattern, update the SDKs, and update source releases
Date: Thu, 03 Oct 2024 22:18:35 +0000
Message-ID: <346043.rc1786900028@nixpkgs.nixlore.dev>
In-Reply-To: <346043.rc1786235979@nixpkgs.nixlore.dev>
References: <346043@nixpkgs.nixlore.dev> <346043.rc1786235979@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/346043#discussion_r1786900028
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/darwin-packages.nix b/pkgs/top-level/darwin-packages.nix
> @@ -72,31 +72,11 @@ makeScopeWithSplicing' {
> [...]
> -    ) Security;
> -  };
> +  stubs = lib.genAttrs [
> +  ] (mkStub apple_sdk.version);
>  in
>  
> -impure-cmds // appleSourcePackages // chooseLibs // {
> +impure-cmds // appleSourcePackages // stubs // {

Yeah. Would it be worth splitting it to `stubs // chooseLibs` and move the commit dropping the libs to later?
