From: "lilyinstarlight" <lilyinstarlight@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] astyle: 3.1 -> 3.4.10
Date: Thu, 16 Nov 2023 22:40:10 +0000
Message-ID: <266927.rc1396451699@nixpkgs.nixlore.dev>
In-Reply-To: <266927.patch.fc1e1f36dc1b@nixpkgs.nixlore.dev>
References: <266927@nixpkgs.nixlore.dev> <266927.patch.fc1e1f36dc1b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/266927#discussion_r1396451699
X-GitHub-Login: lilyinstarlight
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/misc/astyle/default.nix b/pkgs/development/tools/misc/astyle/default.nix
> @@ -2,11 +2,11 @@
> [...]
>    pname = "astyle";
> -  version = "3.1";
> +  version = "3.4.10";
>  
>    src = fetchurl {
> -    url = "mirror://sourceforge/${pname}/${pname}_${version}_linux.tar.gz";
> -    sha256 = "1ms54wcs7hg1bsywqwf2lhdfizgbk7qxc9ghasxk8i99jvwlrk6b";
> +    url = "mirror://sourceforge/project/${pname}/${pname}/${pname}%203.4/${pname}-${version}.tar.bz2";

```suggestion
    url = "mirror://sourceforge/${pname}/${pname}-${version}.tar.bz2";
```

It looks like you can use the simpler URL here (otherwise the `3.4` should be un-hardcoded in the URL via `lib.majorMinor`, but just changing it to the shorter URL is easier)
