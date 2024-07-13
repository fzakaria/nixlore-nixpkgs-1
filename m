From: "mindstorms6" <mindstorms6@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python311Packages.knocki: init at 0.3.1
Date: Sat, 13 Jul 2024 21:31:12 +0000
Message-ID: <326900.rc1676951612@nixpkgs.nixlore.dev>
In-Reply-To: <326900.rc1676949569@nixpkgs.nixlore.dev>
References: <326900@nixpkgs.nixlore.dev> <326900.rc1676949569@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/326900#discussion_r1676951612
X-GitHub-Login: mindstorms6
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/knocki/default.nix b/pkgs/development/python-modules/knocki/default.nix
> @@ -0,0 +1,60 @@
> [...]
> +  };
> +
> +  nativeBuildInputs = [ poetry-core ];
> +
> +  postPatch = ''
> +    substituteInPlace pyproject.toml \
> +      --replace-fail "--cov" ""
> +  '';

I can certainly do that!

Only issue being the project uses the plugin `covdefaults` which isn't yet in `nixpkgs`

```
[tool.coverage.run]
plugins = ["covdefaults"]
source = ["knocki"]
```

I can instead do this:

```
postPatch = ''
    substituteInPlace pyproject.toml \
      --replace-fail "[\"covdefaults\"]" "[]"
  '';
```

To remove the plugin usage until `covdefaults` is in `nixpkgs`

Would that be better?
