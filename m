From: "strangeglyph" <strangeglyph@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] sabnzbd: module settings, secrets management
Date: Mon, 07 Jul 2025 15:03:21 +0000
Message-ID: <416165.rc2190352886@nixpkgs.nixlore.dev>
In-Reply-To: <416165.rc2190109275@nixpkgs.nixlore.dev>
References: <416165@nixpkgs.nixlore.dev> <416165.rc2190109275@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/416165#discussion_r2190352886
X-GitHub-Login: strangeglyph
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/sabnzbd/config_merge.py b/nixos/modules/services/networking/sabnzbd/config_merge.py
> @@ -0,0 +1,19 @@
> [...]
> +for path in sys.argv[1:]:
> +    if os.path.isfile(path):
> +        with open(path) as f:
> +            try:
> +              update = ConfigObj(f)
> +              base.merge(update)
> +            except ParseError as e:
> +              raise Exception(f"Failed to merge {path}") from e

python's `from` syntax will wrap and expose the error:
```python
>>> raise RuntimeError("Splines disreticulated") from Exception("Critical gravitas shortage detected")
Exception: Critical gravitas shortage detected

The above exception was the direct cause of the following exception:

Traceback (most recent call last):
  File "<stdin>", line 1, in <module>
RuntimeError: Splines disreticulated
```
