From: "afh" <afh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sword: 1.8.1 -> 1.9.0
Date: Fri, 17 May 2024 13:38:24 +0000
Message-ID: <312310.rc1605020865@nixpkgs.nixlore.dev>
In-Reply-To: <312310.rc1604251423@nixpkgs.nixlore.dev>
References: <312310@nixpkgs.nixlore.dev> <312310.rc1604251423@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/312310#discussion_r1605020865
X-GitHub-Login: afh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sw/sword/package.nix b/pkgs/by-name/sw/sword/package.nix
> @@ -1,32 +1,53 @@
> [...]
>    pname = "sword";
> -  version = "1.8.1";
> +  version = "1.9.0";
>  
>    src = fetchurl {
> -    url = "https://www.crosswire.org/ftpmirror/pub/sword/source/v1.8/${pname}-${version}.tar.gz";
> -    sha256 = "14syphc47g6svkbg018nrsgq4z6hid1zydax243g8dx747vsi6nf";
> +    url = "https://www.crosswire.org/ftpmirror/pub/sword/source/v${lib.versions.majorMinor finalAttrs.version}/sword-${finalAttrs.version}.tar.gz";

@AndersonTorres maybe you could lend your expertise on this:

When I change the package `src` to be:
```
  src = fetchsvn {
    url = "https://crosswire.org/svn/sword/tags/sword-${lib.replaceStrings ["."] ["-"] finalAttrs.version}";
    hash = "sha256-QkCc894vrxEIUj4sWsB0XSH57SpceO2HjuncwwNCa4o=";
  };
```

and do a `nix build .#sword` I see the following error:
```
       > svn: E155000: Destination directory exists; please remove the directory or use --force to overwrite
       > svn: E155000: '/nix/store/r001qz6gcg5ks5crlksa577xwkdhg6fq-sword-sword-1-9-0-rHEAD/bindings/objc/sword' already exists
```

What could be the reason for that? Any ideas?
