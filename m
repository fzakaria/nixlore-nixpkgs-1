From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] entangled: init at 2.1.12
Date: Mon, 24 Mar 2025 13:19:10 +0000
Message-ID: <357554.rc2010167552@nixpkgs.nixlore.dev>
In-Reply-To: <357554.patch.eb81f677c796@nixpkgs.nixlore.dev>
References: <357554@nixpkgs.nixlore.dev> <357554.patch.eb81f677c796@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/357554#discussion_r2010167552
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/mawk/default.nix b/pkgs/development/python-modules/mawk/default.nix
> @@ -0,0 +1,31 @@
> [...]
> +    tag = "v${version}";
> +    hash = "sha256-Z/kQ1h+uQWzO4FYJ7Lok9GiXgTHuoQq9icBevPmlVPM=";
> +  };
> +
> +  build-system = [
> +    poetry-core
> +  ];
> +

```suggestion
  pythonImportsCheck = [ "mawk" ];

  nativeCheckInputs = [
    pytestCheckHook
  ];
```
To run the test suite
