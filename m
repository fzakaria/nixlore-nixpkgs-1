From: "Misterio77" <Misterio77@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mackup: init at 0.8.40
Date: Fri, 17 May 2024 16:43:22 +0000
Message-ID: <311340.rc1605303772@nixpkgs.nixlore.dev>
In-Reply-To: <311340.patch.61d1d59c32e6@nixpkgs.nixlore.dev>
References: <311340@nixpkgs.nixlore.dev> <311340.patch.61d1d59c32e6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/311340#discussion_r1605303772
X-GitHub-Login: Misterio77
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ma/mackup/package.nix b/pkgs/by-name/ma/mackup/package.nix
> @@ -0,0 +1,44 @@
> [...]
> +  ];
> +
> +  propagatedBuildInputs = with python3Packages; [
> +    setuptools
> +    six
> +    docopt
> +  ];
> +

```suggestion

  postPatch = ''
    substituteInPlace mackup/utils.py \
      --replace '"/usr/bin/pgrep"' '"${lib.getExe' procps "pgrep"}"'
  '';
```

Here's a fix for pgrep!
