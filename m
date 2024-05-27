From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] epy: init at 2023.6.11
Date: Mon, 27 May 2024 08:26:54 +0000
Message-ID: <291516.rc1615678821@nixpkgs.nixlore.dev>
In-Reply-To: <291516.patch.52e7c4d8d0d6@nixpkgs.nixlore.dev>
References: <291516@nixpkgs.nixlore.dev> <291516.patch.52e7c4d8d0d6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/291516#discussion_r1615678821
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ep/epy/package.nix b/pkgs/by-name/ep/epy/package.nix
> @@ -0,0 +1,26 @@
> [...]
> +    pname = "epy_reader";
> +    hash = "sha256-gel503e8DXjrMJK9lpAZ6GxQsrahKX+SjiyRwKbiJUY=";
> +  };
> +
> +  nativeBuildInputs = [ python3Packages.setuptools ];
> +
> +  # Project has no tests
> +  pythonImportsCheck = false;

```suggestion
  pythonImportsCheck = [
    "epy_reader.cli"
    "epy_reader.reader"
  ];
```
based on https://github.com/wustho/epy/blob/6b0e9fe0773f05fdf844b574f0f28df3961f60ab/src/epy_reader/__main__.py#L5-L6
