From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312Packages.yara-x: init at 0.13.0
Date: Thu, 13 Mar 2025 05:12:17 +0000
Message-ID: <389432.rc1992800653@nixpkgs.nixlore.dev>
In-Reply-To: <389432.patch.fbfcaf8c6d1c@nixpkgs.nixlore.dev>
References: <389432@nixpkgs.nixlore.dev> <389432.patch.fbfcaf8c6d1c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/389432#discussion_r1992800653
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/yara-x/default.nix b/pkgs/development/python-modules/yara-x/default.nix
> @@ -0,0 +1,61 @@
> [...]
> +    tag = "v${version}";
> +    hash = "sha256-ZSJHvpRZO6Tbw7Ct4oD6QmuV4mJ4RGW5gnT6PTX+nC8=";
> +  };
> +
> +  postPatch = ''
> +    cp py/pyproject.toml .
> +    echo 'manifest-path = "py/Cargo.toml"' >> pyproject.toml
> +  '';

```suggestion
  buildAndTestSubdir = "py";
```
