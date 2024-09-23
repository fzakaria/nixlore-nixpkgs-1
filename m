From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.confusable-homoglyphs: init at 3.3.1
Date: Mon, 23 Sep 2024 04:55:02 +0000
Message-ID: <343821.rc1770770490@nixpkgs.nixlore.dev>
In-Reply-To: <343821.patch.471b57a2549f@nixpkgs.nixlore.dev>
References: <343821@nixpkgs.nixlore.dev> <343821.patch.471b57a2549f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/343821#discussion_r1770770490
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/confusable-homoglyphs/default.nix b/pkgs/development/python-modules/confusable-homoglyphs/default.nix
> @@ -0,0 +1,57 @@
> [...]
> +
> +  optional-dependencies = {
> +    cli = [ click ];
> +  };
> +
> +  checkInputs = [ unittestCheckHook ] ++ optional-dependencies.cli;
> +
> +  pythonImportsCheck = [ (kebabToSnake pname) ];

```suggestion
  pythonImportsCheck = [ "confusable-homoglyphs" ];
```
`pname` should not be reused.
See https://github.com/NixOS/nixpkgs/issues/277994
