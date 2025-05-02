From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskellPackages: remove unneeded jailbreaks
Date: Fri, 02 May 2025 06:16:54 +0000
Message-ID: <403491.rc2071149078@nixpkgs.nixlore.dev>
In-Reply-To: <403491.patch.d655219d6fcc@nixpkgs.nixlore.dev>
References: <403491@nixpkgs.nixlore.dev> <403491.patch.d655219d6fcc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/403491#discussion_r2071149078
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/configuration-common.nix b/pkgs/development/haskell-modules/configuration-common.nix
> @@ -2577,8 +2564,6 @@ self: super:
> 
>    # Overly strict bounds on tasty-quickcheck (test suite) (< 0.11)
>    hashable = doJailbreak super.hashable;
> -  # https://github.com/well-typed/cborg/issues/340
> -  cborg = doJailbreak super.cborg;

This one is handled in #403468, because it causes many rebuilds. Let's remove it here and see whether that reduces the rebuilds to an acceptable number for now.
