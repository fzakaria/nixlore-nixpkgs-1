From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] opencascade-occt: 7.6.2 -> 7.8.1; opencascade-occt_7_6: init at 7.6.2
Date: Mon, 06 May 2024 14:55:05 +0000
Message-ID: <309347.rc1591135991@nixpkgs.nixlore.dev>
In-Reply-To: <309347.patch.a7975f9a540b@nixpkgs.nixlore.dev>
References: <309347@nixpkgs.nixlore.dev> <309347.patch.a7975f9a540b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/309347#discussion_r1591135991
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -23693,6 +23693,17 @@ with pkgs;
> [...]
>  
> +  opencascade-occt_7_6 = opencascade-occt.overrideAttrs rec {
> +    pname = "opencascade-occt";
> +    version = "7.6.2";
> +    commit = "V${builtins.replaceStrings ["."] ["_"] version}";
> +    src = fetchurl {
> +      name = "occt-${commit}.tar.gz";
> +      url = "https://git.dev.opencascade.org/gitweb/?p=occt.git;a=snapshot;h=${commit};sf=tgz";

```suggestion
    src = let
      commit = "V${builtins.replaceStrings ["."] ["_"] version}";
    in fetchurl {
      name = "occt-${commit}.tar.gz";
      url = "https://git.dev.opencascade.org/gitweb/?p=occt.git;a=snapshot;h=${commit};sf=tgz";
```
so that we don't assume, that this gets propagated correctly
