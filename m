From: "getchoo" <getchoo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.octave-kernel: init at 0.36.0
Date: Thu, 12 Dec 2024 06:00:26 +0000
Message-ID: <364327.rc1881430754@nixpkgs.nixlore.dev>
In-Reply-To: <364327.patch.9575a71ce795@nixpkgs.nixlore.dev>
References: <364327@nixpkgs.nixlore.dev> <364327.patch.9575a71ce795@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/364327#discussion_r1881430754
X-GitHub-Login: getchoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/octave-kernel/default.nix b/pkgs/development/python-modules/octave-kernel/default.nix
> @@ -0,0 +1,53 @@
> [...]
> +    ];
> +  };
> +
> +  passthru = {
> +    dependency-groups = { };
> +  };
> +
> +  pyproject = true;

Bit of a nitpick, but usually the first attributes in a Python module expression are ordered like so

```nix
{
  pname = "...";
  version = "...";
  pyproject = true;

  disabled = pythonOlder "3.7";

  src = { };

  build-system = [ ];

  dependencies = [ ];

  meta = { };
}
```
This isn't a hardset rule or anything though, so feel free to ignore ;)
