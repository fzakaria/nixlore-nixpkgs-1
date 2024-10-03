From: "reckenrode" <reckenrode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] darwin: change the SDK pattern, update the SDKs, and update source releases
Date: Thu, 03 Oct 2024 20:19:23 +0000
Message-ID: <346043.rc1786799072@nixpkgs.nixlore.dev>
In-Reply-To: <346043.rc1786065340@nixpkgs.nixlore.dev>
References: <346043@nixpkgs.nixlore.dev> <346043.rc1786065340@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/346043#discussion_r1786799072
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/darwin-packages.nix b/pkgs/top-level/darwin-packages.nix
> @@ -148,6 +148,8 @@ impure-cmds // appleSourcePackages // chooseLibs // {
>    # Removes propagated packages from the stdenv, so those packages can be built without depending upon themselves.
>    bootstrapStdenv = mkBootstrapStdenv pkgs.stdenv;
>  
> +  libSystem = callPackage ../os-specific/darwin/libSystem { };

If `stdenv.cc.libc` is `null`, the stdenv is treated as not having a libc by cc-wrapper (`noLibc` must be true). I don’t know what the implication of that is, but Darwin does have a libc. It’s just that it’s found dynamically at build time instead of being known at evaluation time.
