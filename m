From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] tbump: init at 6.11.0
Date: Tue, 11 Jun 2024 20:59:52 +0000
Message-ID: <318548.rc1635475986@nixpkgs.nixlore.dev>
In-Reply-To: <318548.patch.7ca220b9f6dc@nixpkgs.nixlore.dev>
References: <318548@nixpkgs.nixlore.dev> <318548.patch.7ca220b9f6dc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/318548#discussion_r1635475986
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/cli-ui/default.nix b/pkgs/development/python-modules/cli-ui/default.nix
> @@ -0,0 +1,52 @@
> [...]
> +    inherit pname version;
> +    hash = "sha256-L2flDPR052rRYMPmYLutmL+LjfuNhHdl86Jht+E8Bfo=";
> +  };
> +
> +  prePatch = ''
> +    substituteInPlace pyproject.toml \
> +        --replace 'tabulate = "^0.8.3"' 'tabulate = ">=0.8.3"'
> +  '';

```suggestion
  pythonRelaxDeps = [
    "tabulate"
  ];
```
