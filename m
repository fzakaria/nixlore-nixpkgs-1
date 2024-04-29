From: "maralorn" <maralorn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskellPackages.linux-namespaces: fix build in ghc < 9.6
Date: Mon, 29 Apr 2024 07:22:21 +0000
Message-ID: <307588.rc1582633608@nixpkgs.nixlore.dev>
In-Reply-To: <307588.patch.08026fcd47a5@nixpkgs.nixlore.dev>
References: <307588@nixpkgs.nixlore.dev> <307588.patch.08026fcd47a5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/307588#discussion_r1582633608
X-GitHub-Login: maralorn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/configuration-common.nix b/pkgs/development/haskell-modules/configuration-common.nix
> @@ -2998,6 +2998,14 @@ self: super: {
>    # 2024-03-25: HSH broken because of the unix-2.8.0.0 breaking change
>    HSH = appendPatches [./patches/HSH-unix-openFd.patch] super.HSH;
> 
> +  # Support unix < 2.8 to build in older ghc than 9.6
> +  linux-namespaces = appendPatch
> +    (fetchpatch {
> +      url = "https://github.com/redneb/hs-linux-namespaces/pull/4/commits/f4a3546541bb6c7172fdd03e177a961da60e3951.patch";

Githubs PR patch urls are unstable.
```suggestion
      url = "https://github.com/redneb/hs-linux-namespaces/commit/f4a3546541bb6c7172fdd03e177a961da60e3951.patch";
```
