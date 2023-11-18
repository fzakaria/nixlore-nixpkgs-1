From: "andrevmatos" <andrevmatos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] awscli2: override version of old python pkgs too
Date: Sat, 18 Nov 2023 00:04:06 +0000
Message-ID: <267878.rc1398003657@nixpkgs.nixlore.dev>
In-Reply-To: <267878.rc1397310928@nixpkgs.nixlore.dev>
References: <267878@nixpkgs.nixlore.dev> <267878.rc1397310928@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/267878#discussion_r1398003657
X-GitHub-Login: andrevmatos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/admin/awscli2/default.nix b/pkgs/tools/admin/awscli2/default.nix
> @@ -14,12 +14,14 @@ let
> [...]
> +        version = "0.17.21";
>          src = prev.src.override {
>            version = "0.17.21";
>            hash = "sha256-i3zml6LyEnUqNcGsQURx3BbEJMlXO+SSa1b/P10jt68=";
>          };
>        });
>        urllib3 = prev.urllib3.overridePythonAttrs (prev: {
> +        version = "1.26.18";

@FliegendeWurst the error message means that `mk-python-derivation` has set that, if `pyproject` is not null then `format` must be null; since `pyproject = true` in the up-to-date nixpkgs urllib3, when this is overriden here for the downgraded version and set `format = "setuptools"`, the assertion fails; You may not be getting this error yet because this happens only in latest nixpkgs master and nixos-unstable-small.

The fix, as I suggested, is to ensure `pyproject = null` in the override, so the `format = "setuptools"` is respected and the assertion doesn't fail.

About the `rec`, I don't know whay you mean by _rec override_, but just to give a concrete example, it should be enough to set something like this in this file:
```nix
      urllib3 = prev.urllib3.overridePythonAttrs (prev: rec {
        version = "1.26.18";
        format = "setuptools";
        pyproject = null;
        src = prev.src.override {
          inherit version;
          hash = "sha256-+OzBu6VmdBNFfFKauVW/jGe0XbeZ0VkGYmFxnjKFgKA=";
        };
      });
```
