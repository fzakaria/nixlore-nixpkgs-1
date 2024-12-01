From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pyfa: 2.60.2 -> 2.61.0
Date: Sun, 01 Dec 2024 14:55:38 +0000
Message-ID: <356622.rc1864920234@nixpkgs.nixlore.dev>
In-Reply-To: <356622.patch.f05b34d39c97@nixpkgs.nixlore.dev>
References: <356622@nixpkgs.nixlore.dev> <356622.patch.f05b34d39c97@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/356622#discussion_r1864920234
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/py/pyfa/package.nix b/pkgs/by-name/py/pyfa/package.nix
> @@ -1,31 +1,124 @@
> [...]
> +  # upstream does not include setup.py
> +  #
> +  patchPhase = ''
> +    cat > setup.py <<EOF
> +      from setuptools import setup
> +      setup(
> +        name = "${pname}",
> +        version = "${version}",

(continued from https://github.com/NixOS/nixpkgs/pull/356622#discussion_r1864919471)
instead of escaping `EOF` you could
```suggestion
        name = "$pname",
        version = "$version",
```
in turn making the version overrideable
