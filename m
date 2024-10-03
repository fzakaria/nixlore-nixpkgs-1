From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] darwin: change the SDK pattern, update the SDKs, and update source releases
Date: Thu, 03 Oct 2024 13:33:37 +0000
Message-ID: <346043.rc1786235979@nixpkgs.nixlore.dev>
In-Reply-To: <346043.patch.4fbe41403dfa@nixpkgs.nixlore.dev>
References: <346043@nixpkgs.nixlore.dev> <346043.patch.4fbe41403dfa@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/346043#discussion_r1786235979
X-GitHub-Login: emilazy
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

(Just noting that this seems like the kind of commit that might break bisection.)
