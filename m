From: "Guanran928" <Guanran928@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zen-browser: init at 1.23.4b
Date: Sat, 25 Apr 2026 09:12:28 +0000
Message-ID: <363992.rc3141746692@nixpkgs.nixlore.dev>
In-Reply-To: <363992.patch.2e6e6a9e8553@nixpkgs.nixlore.dev>
References: <363992@nixpkgs.nixlore.dev> <363992.patch.2e6e6a9e8553@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/363992#discussion_r3141746692
X-GitHub-Login: Guanran928
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ze/zen-browser/package.nix b/pkgs/by-name/ze/zen-browser/package.nix
> @@ -0,0 +1,170 @@
> [...]
> +      tag = version;
> +      hash = "sha256-a0Uxwjd8//IKZQhIxnF/pYBtq/FX9CBs5wU4k9tAS2g=";
> +      fetchSubmodules = true;
> +    };
> +
> +    postUnpack = ''
> +      mkdir source/engine
> +      tar --extract --file=${firefoxSrc} --directory=source/engine

Else the source will be extracted at 'source/engine/firefox-\<version>/'
```suggestion
      tar --extract --file=${firefoxSrc} --directory=source/engine --strip-components=1
```
