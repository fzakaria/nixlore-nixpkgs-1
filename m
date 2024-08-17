From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312Packages.genson: init at 1.3.0
Date: Sat, 17 Aug 2024 09:51:35 +0000
Message-ID: <335221.rc1720750064@nixpkgs.nixlore.dev>
In-Reply-To: <335221.patch.7f6ba9f71c47@nixpkgs.nixlore.dev>
References: <335221@nixpkgs.nixlore.dev> <335221.patch.7f6ba9f71c47@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/335221#discussion_r1720750064
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/genson/default.nix b/pkgs/development/python-modules/genson/default.nix
> @@ -0,0 +1,49 @@
> [...]
> +    rev = "refs/tags/v${version}";
> +    hash = "sha256-Bb2PRuZuj/yotb78MbLgVwi4Fz7hbnXJmoXTe4kg43k=";
> +  };
> +
> +  build-system = [
> +    setuptools-scm
> +    wheel
> +  ];

```suggestion
  build-system = [ setuptools ];
```
The upstream is sometimes wrong, `wheel` is not needed `build-system`.
https://setuptools.pypa.io/en/latest/build_meta.html

Also, we should use `setuptools` instead of `setuptools-scm`.
https://github.com/wolverdude/GenSON/blob/0f23e98f788232c384b38307cb26138e94fc77aa/pyproject.toml#L2
