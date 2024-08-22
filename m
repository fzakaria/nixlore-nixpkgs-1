From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python312Packages.webassets: drop nose dependency
Date: Thu, 22 Aug 2024 14:12:37 +0000
Message-ID: <334483.rc1727141992@nixpkgs.nixlore.dev>
In-Reply-To: <334483.patch.9a2141369940@nixpkgs.nixlore.dev>
References: <334483@nixpkgs.nixlore.dev> <334483.patch.9a2141369940@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/334483#discussion_r1727141992
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/flask-assets/default.nix b/pkgs/development/python-modules/flask-assets/default.nix
> @@ -13,13 +14,21 @@ buildPythonPackage rec {
> [...]
> +      hash = "sha256-Feo7gHHmHtWRB+3XvlECdU4i5rpyjyKEYEUCuy24rf4=";
> +    })
> +  ];
> +
> +  postPatch = ''
>      substituteInPlace tests/test_integration.py --replace 'static_path=' 'static_url_path='
>      substituteInPlace tests/test_integration.py --replace "static_folder = '/'" "static_folder = '/x'"
>      substituteInPlace tests/test_integration.py --replace "'/foo'" "'/x/foo'"

```suggestion
    substituteInPlace tests/test_integration.py \
      --replace-fail 'static_path=' 'static_url_path=' \
      --replace-fail "static_folder = '/'" "static_folder = '/x'" \
      --replace-fail "'/foo'" "'/x/foo'"
```
