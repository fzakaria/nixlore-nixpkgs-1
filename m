From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] darwin: change the SDK pattern, update the SDKs, and update source releases
Date: Thu, 03 Oct 2024 11:30:49 +0000
Message-ID: <346043.rc1786065340@nixpkgs.nixlore.dev>
In-Reply-To: <346043.patch.4fbe41403dfa@nixpkgs.nixlore.dev>
References: <346043@nixpkgs.nixlore.dev> <346043.patch.4fbe41403dfa@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/346043#discussion_r1786065340
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/darwin-packages.nix b/pkgs/top-level/darwin-packages.nix
> @@ -148,6 +148,8 @@ impure-cmds // appleSourcePackages // chooseLibs // {
>    # Removes propagated packages from the stdenv, so those packages can be built without depending upon themselves.
>    bootstrapStdenv = mkBootstrapStdenv pkgs.stdenv;
>  
> +  libSystem = callPackage ../os-specific/darwin/libSystem { };

Note to self: This is different from the `Libsystem` which already exists. (Hopefully I will learn why this exists later in the review!)
