From: "de11n" <de11n@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python311Packages.anthropic: 0.19.1 -> 0.25.6
Date: Tue, 30 Apr 2024 19:40:12 +0000
Message-ID: <307401.rc1585441465@nixpkgs.nixlore.dev>
In-Reply-To: <307401.patch.6da08f5f1152@nixpkgs.nixlore.dev>
References: <307401@nixpkgs.nixlore.dev> <307401.patch.6da08f5f1152@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/307401#discussion_r1585441465
X-GitHub-Login: de11n
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/anthropic/default.nix b/pkgs/development/python-modules/anthropic/default.nix
> @@ -56,11 +64,20 @@ buildPythonPackage rec {
> [...]
>    disabledTestPaths = [
>      # require network access
>      "tests/api_resources"
>    ];
>  
> +  disableTests = [
> +    # require network access
> +    "test_copy_build_request"

It doesn't seem like this has anything to do with network access.

```suggestion
    "test_copy_build_request" # upstream needs to fix a memory leak
```
