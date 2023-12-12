From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/48] Changes to build GHC 9.8 (and HLS) on `aarch64-darwin`
Date: Tue, 12 Dec 2023 12:07:44 +0000
Message-ID: <273710.rc1423899812@nixpkgs.nixlore.dev>
In-Reply-To: <273710.patch.c238ff1fff06@nixpkgs.nixlore.dev>
References: <273710@nixpkgs.nixlore.dev> <273710.patch.c238ff1fff06@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/273710#discussion_r1423899812
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/configuration-ghc-9.8.x.nix b/pkgs/development/haskell-modules/configuration-ghc-9.8.x.nix
> @@ -48,27 +49,119 @@ self: super: {
>    unix = null;
>    xhtml = null;
>  
> -  # https://github.com/tibbe/unordered-containers/issues/214
> -  unordered-containers = dontCheck super.unordered-containers;
> +  aeson = super.aeson_2_2_1_0;

Version changes should always use `self`, so any changes to the versioned attribute in the same overlay still get applied. This problem is present basically everywhere in this change, so I'm noting it only here.

It is also good practice to put `doDistribute` in front, so Hydra won't skip creating a job entry for this attribute if it is explicitly requested.

```suggestion
  aeson = doDistribute self.aeson_2_2_1_0;
```
