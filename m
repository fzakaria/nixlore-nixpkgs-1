From: "rennsax" <rennsax@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] double-entry-generator: init at 2.7.1
Date: Thu, 10 Oct 2024 01:56:31 +0000
Message-ID: <347402.rc1794462551@nixpkgs.nixlore.dev>
In-Reply-To: <347402.rc1794333676@nixpkgs.nixlore.dev>
References: <347402@nixpkgs.nixlore.dev> <347402.rc1794333676@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/347402#discussion_r1794462551
X-GitHub-Login: rennsax
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/do/double-entry-generator/package.nix b/pkgs/by-name/do/double-entry-generator/package.nix
> @@ -0,0 +1,28 @@
> [...]
> +  };
> +
> +  vendorHash = "sha256-Xedva9oGteOnv3rP4Wo3sOHIPyuy2TYwkZV2BAuxY4M=";
> +
> +  postInstall = ''
> +    rm $out/bin/hack
> +  '';
> +

At least on my environment (aarch64-darwin) it is bash.

```console
$ /bin/sh --version
GNU bash, version 3.2.57(1)-release (arm64-apple-darwin23)
Copyright (C) 2007 Free Software Foundation, Inc.
```

But I think it will be more consistent to use `bash`, in case the upstream can update the test scripts to reply on the new features of bash.
