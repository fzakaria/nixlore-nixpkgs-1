From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] geist-font: init at 1.1.0
Date: Mon, 30 Oct 2023 17:24:18 +0000
Message-ID: <264285.rc1376574834@nixpkgs.nixlore.dev>
In-Reply-To: <264285.rc1375915118@nixpkgs.nixlore.dev>
References: <264285@nixpkgs.nixlore.dev> <264285.rc1375915118@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/264285#discussion_r1376574834
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ge/geist-font/package.nix b/pkgs/by-name/ge/geist-font/package.nix
> @@ -0,0 +1,28 @@
> [...]
> +    repo = "geist-font";
> +    rev = version;
> +    hash = "sha256-WAzNsA80qhBvhutYoHTbp7QbcScNfGWBKIvOA3/ERlc=";
> +  };
> +
> +  postInstall = ''
> +    install -Dm444 packages/next/dist/fonts/geist-{mono,sans}/*.woff2 -t $out/share/fonts/woff2
> +  '';

It does not make the package "less overrideable".

```nix
pkgs.geist-font.overrideAttrs (oldAttrs: {
  postInstall = oldAttrs.postInstall + ''
    ...
  '';
})
```

And nothing in the docs suggest that `postInstall` is for end users only, nor does the thousands of packages that already use it:

```
~/nixpkgs/ > rg 'postInstall =' | wc -l
3420
```
