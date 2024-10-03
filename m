From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] darwin: change the SDK pattern, update the SDKs, and update source releases
Date: Thu, 03 Oct 2024 11:37:43 +0000
Message-ID: <346043.rc1786073806@nixpkgs.nixlore.dev>
In-Reply-To: <346043.patch.4fbe41403dfa@nixpkgs.nixlore.dev>
References: <346043@nixpkgs.nixlore.dev> <346043.patch.4fbe41403dfa@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/346043#discussion_r1786073806
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/darwin-packages.nix b/pkgs/top-level/darwin-packages.nix
> @@ -242,6 +242,11 @@ impure-cmds // appleSourcePackages // chooseLibs // {
>        setupHook = null;
>      });
>  
> +  xcodeProjectCheckHook = pkgs.makeSetupHook {
> +    name = "xcode-project-check-hook";
> +    propagatedBuildInputs = [ pkgs.pkgsBuildHost.openssl ];

I guess OpenSSL is already a rebootstrap for Darwin? Is this preferable to using `shasum`?

(Actually, does this hook cause a rebootstrap in the first place?)
