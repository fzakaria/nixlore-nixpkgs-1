From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] normcap: refactor, wrap with runtime inputs, enable checks, add maintainer
Date: Thu, 23 Nov 2023 09:56:21 +0000
Message-ID: <268840.rc1403151298@nixpkgs.nixlore.dev>
In-Reply-To: <268840.patch.e928afbe8b54@nixpkgs.nixlore.dev>
References: <268840@nixpkgs.nixlore.dev> <268840.patch.e928afbe8b54@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/268840#discussion_r1403151298
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/no/normcap/package.nix b/pkgs/by-name/no/normcap/package.nix
> @@ -0,0 +1,117 @@
> [...]
> +    ps.pytestCheckHook
> +    ps.pytest-qt
> +    ps.pytest-xvfb
> +    ps.toml
> +    ps.types-toml
> +    ps.typing-extensions
> +    xorg.xorgserver
> +  ];

```suggestion
  nativeCheckInputs = wrapperDeps ++ (with python3.pkgs; [
    pytestCheckHook
    pytest-qt
    pytest-xvfb
    toml
    types-toml
    typing-extensions
    xorg.xorgserver
  ]);
```
