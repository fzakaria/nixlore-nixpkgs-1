From: "hellwolf" <hellwolf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] python312Packages.web3: 6.5.0 -> 7.2.0
Date: Fri, 17 Jan 2025 09:09:08 +0000
Message-ID: <373563.rc1919785631@nixpkgs.nixlore.dev>
In-Reply-To: <373563.rc1918207756@nixpkgs.nixlore.dev>
References: <373563@nixpkgs.nixlore.dev> <373563.rc1918207756@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/373563#discussion_r1919785631
X-GitHub-Login: hellwolf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pyunormalize/default.nix b/pkgs/development/python-modules/pyunormalize/default.nix
> @@ -0,0 +1,34 @@
> [...]
> +  pname = "pyunormalize";
> +  version = "16.0.0";
> +  pyproject = true;
> +
> +  src = fetchFromGitHub {
> +    owner = "mlodewijck";
> +    repo = pname;
> +    tag = "4b45c576567fb0293acb93a308c97cbaba3caa5f";

```
  src = fetchPypi {
    inherit pname version;
    hash = "sha256-Lh37tKEYFUrib3BxBCalKjZLkmyRkfdkYB9ajLEnYfc=";
  };
```

I tried with fetchPypi, but the build fails at the pythonImportsCheck. Revertign to fetchFromGitHub for now.
