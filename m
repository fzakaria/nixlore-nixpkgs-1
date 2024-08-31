From: "sarahec" <sarahec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] matrix-zulip-bridge: init at 0.4.1
Date: Sat, 31 Aug 2024 19:42:59 +0000
Message-ID: <337953.rc1739911158@nixpkgs.nixlore.dev>
In-Reply-To: <337953@nixpkgs.nixlore.dev>
References: <337953@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/337953#discussion_r1739911158
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/matrixzulipbridge/default.nix b/pkgs/development/python-modules/matrixzulipbridge/default.nix
> @@ -0,0 +1,54 @@
> [...]
> +  postPatch = ''
> +    substituteInPlace pyproject.toml \
> +      --replace 'bidict = "^0.22"' 'bidict = "^0.23"' \
> +      --replace 'markdownify = "^0.10"' 'markdownify = "^0.12"' \
> +      --replace 'ruamel-yaml = ">=0.16, <0.18"' 'ruamel-yaml = ">=0.16, <0.19"' \
> +      --replace 'zulip-emoji-mapping = "^1.0.1"' 'zulip-emoji-mapping = "*"' \
> +  '';
> +

```suggestion

pythonImportsCheck = [
  "matrix-zulip-bridge"
];

```

This confirms that the package built and is importable.
