From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python311Packages.wsgi-intercept: disable failing tests
Date: Sun, 26 Nov 2023 13:17:01 +0000
Message-ID: <269161.rc1405398167@nixpkgs.nixlore.dev>
In-Reply-To: <269161.patch.9e25cab74823@nixpkgs.nixlore.dev>
References: <269161@nixpkgs.nixlore.dev> <269161.patch.9e25cab74823@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/269161#discussion_r1405398167
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/wsgi-intercept/default.nix b/pkgs/development/python-modules/wsgi-intercept/default.nix
> @@ -36,6 +41,8 @@ buildPythonPackage rec {
>    ];
>  
>    disabledTests = [
> +    "test_urllib3"

A comment would be helpful for the future. Some like:

```suggestion
    # Tests require network access
    "test_urllib3"
```

Or if possible the actual issue.
