From: "applePrincess" <applePrincess@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] acsccid: 1.1.8 -> 1.1.11
Date: Mon, 30 Jun 2025 06:13:44 +0000
Message-ID: <420911.rc2174300830@nixpkgs.nixlore.dev>
In-Reply-To: <420911.patch.dced40526c72@nixpkgs.nixlore.dev>
References: <420911@nixpkgs.nixlore.dev> <420911.patch.dced40526c72@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/420911#discussion_r2174300830
X-GitHub-Login: applePrincess
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ac/acsccid/package.nix b/pkgs/by-name/ac/acsccid/package.nix
> @@ -14,20 +15,19 @@
> [...]
>  
> -  src = fetchFromGitHub {
> -    owner = "acshk";
> -    repo = "acsccid";
> -    tag = "v${version}";
> -    sha256 = "12aahrvsk21qgpjwcrr01s742ixs44nmjkvcvqyzhqb307x1rrn3";
> +  src = fetchurl {
> +    url = "https://downloads.sourceforge.net/acsccid/acsccid-${finalAttrs.version}.tar.bz2";

Use mirrors

```suggestion
    url = "mirror://sourceforge/acsccid/acsccid-${finalAttrs.version}.tar.bz2";
```
