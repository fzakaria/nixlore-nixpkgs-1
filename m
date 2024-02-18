From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.wagtail-modeladmin: init at 2.0.0
Date: Sun, 18 Feb 2024 17:05:54 +0000
Message-ID: <267816.rc1493807328@nixpkgs.nixlore.dev>
In-Reply-To: <267816.patch.3823eb0f5602@nixpkgs.nixlore.dev>
References: <267816@nixpkgs.nixlore.dev> <267816.patch.3823eb0f5602@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/267816#discussion_r1493807328
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/wagtail-modeladmin/default.nix b/pkgs/development/python-modules/wagtail-modeladmin/default.nix
> @@ -0,0 +1,56 @@
> [...]
> +    dj-database-url
> +  ];
> +
> +  pythonImportsCheck = [ "wagtail_modeladmin" ];
> +
> +  checkPhase = ''
> +    ${python.interpreter} testmanage.py test
> +  '';

```suggestion
  checkPhase = ''
    runHook preCheck
    ${python.interpreter} testmanage.py test
    runHook postCheck
  '';
```
