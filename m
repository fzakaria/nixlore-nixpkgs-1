From: "leona-ya" <leona-ya@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lavacli: init at 2.2.0
Date: Tue, 25 Feb 2025 12:51:18 +0000
Message-ID: <384855.rc1969721167@nixpkgs.nixlore.dev>
In-Reply-To: <384855.patch.a0ce21f5a6dc@nixpkgs.nixlore.dev>
References: <384855@nixpkgs.nixlore.dev> <384855.patch.a0ce21f5a6dc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/384855#discussion_r1969721167
X-GitHub-Login: leona-ya
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/la/lavacli/package.nix b/pkgs/by-name/la/lavacli/package.nix
> @@ -0,0 +1,39 @@
> [...]
> +  dependencies = with python3.pkgs; [
> +    aiohttp
> +    jinja2
> +    requests
> +    ruamel-yaml
> +    voluptuous
> +  ];
> +

I suggest adding

```
  nativeCheckInputs = with python3.pkgs; [
    pytestCheckHook
    pyzmq
  ];
```
