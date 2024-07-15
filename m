From: "sikmir" <sikmir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] everest-mons: init at 2.0.0
Date: Mon, 15 Jul 2024 12:03:14 +0000
Message-ID: <294416.rc1677718354@nixpkgs.nixlore.dev>
In-Reply-To: <294416.patch.880b07148476@nixpkgs.nixlore.dev>
References: <294416@nixpkgs.nixlore.dev> <294416.patch.880b07148476@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/294416#discussion_r1677718354
X-GitHub-Login: sikmir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ev/everest-mons/package.nix b/pkgs/by-name/ev/everest-mons/package.nix
> @@ -0,0 +1,47 @@
> [...]
> +  ];
> +
> +  pythonImportsCheck = [ "mons" ];
> +  nativeCheckInputs = with python3Packages; [
> +    pytestCheckHook
> +  ];
> +  preCheck = ''
> +    export HOME=$(mktemp -d)

```suggestion
    export HOME=$TMPDIR
```
