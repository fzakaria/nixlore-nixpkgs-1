From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312Packages.kneaddata: init at 0.7.7-alpha
Date: Fri, 13 Dec 2024 10:11:13 +0000
Message-ID: <340230.rc1883690177@nixpkgs.nixlore.dev>
In-Reply-To: <340230.patch.7c8e03d3efda@nixpkgs.nixlore.dev>
References: <340230@nixpkgs.nixlore.dev> <340230.patch.7c8e03d3efda@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/340230#discussion_r1883690177
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/kneaddata/default.nix b/pkgs/development/python-modules/kneaddata/default.nix
> @@ -0,0 +1,31 @@
> [...]
> +
> +  src = fetchFromGitHub {
> +    owner = "biobakery";
> +    repo = "kneaddata";
> +    rev = "refs/tags/${version}";
> +    hash = "sha256-8pXabwMGNZETEXP0A31SInj37pvogyKpJAaAY7aTyns=";
> +  };
> +

```suggestion

  nativeCheckInputs = [ unittestCheckHook ];

  unittestFlagsArray = [ "kneaddata/tests/ '*.py'" ];

  pythonImportsCheck = [ "kneaddata" ];
```
(import check optional)
