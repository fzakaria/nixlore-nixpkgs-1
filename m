From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] git-buildpackage: init at 0.9.37
Date: Sat, 22 Feb 2025 23:42:19 +0000
Message-ID: <381474.rc1966626423@nixpkgs.nixlore.dev>
In-Reply-To: <381474.patch.a41b6d921338@nixpkgs.nixlore.dev>
References: <381474@nixpkgs.nixlore.dev> <381474.patch.a41b6d921338@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/381474#discussion_r1966626423
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gi/git-buildpackage/package.nix b/pkgs/by-name/gi/git-buildpackage/package.nix
> @@ -0,0 +1,83 @@
> [...]
> +    pytestCheckHook
> +    man
> +    pyyaml
> +    rpm
> +  ];
> +
> +  preCheck = ''
> +    export HOME=$(mktemp -d)

```suggestion

```
This should be `writableTmpDirAsHomeHook` in nativeCheckInputs
