From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nv-codec-headers: adopt and refactor
Date: Thu, 22 Feb 2024 19:44:26 +0000
Message-ID: <287918.rc1499848283@nixpkgs.nixlore.dev>
In-Reply-To: <287918.patch.719105a41315@nixpkgs.nixlore.dev>
References: <287918@nixpkgs.nixlore.dev> <287918.patch.719105a41315@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/287918#discussion_r1499848283
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -24075,10 +24075,16 @@ with pkgs;
> [...]
> +  inherit (nv-codec-headers-versions)
> +    nv-codec-headers-9
> +    nv-codec-headers-10
> +    nv-codec-headers-11
> +    nv-codec-headers-12
> +  ;
> +  # A default nv-codec-headers to make people happy
> +  nv-codec-headers = nv-codec-headers-versions.nv-codec-headers-9;

```suggestion
  inherit (callPackages ../development/libraries/nv-codec-headers { })
    nv-codec-headers-9
    nv-codec-headers-10
    nv-codec-headers-11
    nv-codec-headers-12
  ;
  nv-codec-headers = nv-codec-headers-9;
```
I don't think we need that new group here
