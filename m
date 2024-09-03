From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] python312Packages.kaleido: init at 0.2.1
Date: Tue, 03 Sep 2024 03:47:00 +0000
Message-ID: <339136.rc1741391023@nixpkgs.nixlore.dev>
In-Reply-To: <339136.patch.7edc3b600d3e@nixpkgs.nixlore.dev>
References: <339136@nixpkgs.nixlore.dev> <339136.patch.7edc3b600d3e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/339136#discussion_r1741391023
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/kaleido/default.nix b/pkgs/development/python-modules/kaleido/default.nix
> @@ -0,0 +1,77 @@
> [...]
> +  src =
> +    let
> +      pypiPackageName = "kaleido";
> +    in
> +    {
> +      # This library is so cursed that I have to use fetchurl instead of fetchPypi. I am not happy.
> +      x86_64-linux = fetchurl {
> +        url = "https://files.pythonhosted.org/packages/py2.py3/k/kaleido/kaleido-0.2.1-py2.py3-none-manylinux1_x86_64.whl";

```suggestion
        url = "https://files.pythonhosted.org/packages/py2.py3/k/kaleido/kaleido-${version}-py2.py3-none-manylinux1_x86_64.whl";
```
