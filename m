From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] catalyst-browser: init at 3.9.4
Date: Fri, 13 Dec 2024 09:42:12 +0000
Message-ID: <350552.rc1883646657@nixpkgs.nixlore.dev>
In-Reply-To: <350552.patch.54e441ee1ecd@nixpkgs.nixlore.dev>
References: <350552@nixpkgs.nixlore.dev> <350552.patch.54e441ee1ecd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/350552#discussion_r1883646657
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ca/catalyst-browser/package.nix b/pkgs/by-name/ca/catalyst-browser/package.nix
> @@ -0,0 +1,86 @@
> [...]
> +    hash = "sha256-6t1RAxmRc/1fAQT4Qnd42kh3cxgRZr74k8gwebTb0Ic=";
> +    name = "catalyst-${version}.AppImage";
> +  };
> +
> +  appimageContents = appimageTools.extractType2 {
> +    name = "catalyst-${version}";
> +    inherit src;
> +  };

```suggestion
  appimageContents = appimageTools.extractType2 {
    inherit pname src version;
  };
```
