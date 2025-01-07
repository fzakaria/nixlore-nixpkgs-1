From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rc-9front: introduce package tests & do not assume /usr/bin/env and import from coreutils
Date: Tue, 07 Jan 2025 17:44:52 +0000
Message-ID: <279676.rc1905840317@nixpkgs.nixlore.dev>
In-Reply-To: <279676.patch.3e4621e5d917@nixpkgs.nixlore.dev>
References: <279676@nixpkgs.nixlore.dev> <279676.patch.3e4621e5d917@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/279676#discussion_r1905840317
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/rc/rc-9front/package.nix b/pkgs/by-name/rc/rc-9front/package.nix
> @@ -28,6 +34,10 @@ stdenv.mkDerivation {
>    patches = [ ./path.patch ];
>    makeFlags = [ "PREFIX=$(out)" ];
>  
> +  postPatch = ''
> +    substituteInPlace ./rcmain.unix --replace COREUTILS ${coreutils}

```suggestion
    substituteInPlace ./rcmain.unix --replace-fail COREUTILS ${coreutils}
```
