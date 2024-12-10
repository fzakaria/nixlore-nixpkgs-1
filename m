From: "getchoo" <getchoo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python312Packages.django-q2: init at 1.7.4; mailmanPackages.hyperkitty: 1.3.9 -> 1.3.12; mailmanPackages: use python 3.12; python3Packages.django-q: drop
Date: Tue, 10 Dec 2024 04:24:29 +0000
Message-ID: <363754.rc1877281600@nixpkgs.nixlore.dev>
In-Reply-To: <363754.patch.fa8320d2cc9f@nixpkgs.nixlore.dev>
References: <363754@nixpkgs.nixlore.dev> <363754.patch.fa8320d2cc9f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/363754#discussion_r1877281600
X-GitHub-Login: getchoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/django-q2/default.nix b/pkgs/development/python-modules/django-q2/default.nix
> @@ -0,0 +1,97 @@
> [...]
> +    # pyredis refuses to load with hiredis<3.0.0
> +    (hiredis.overrideAttrs (old: rec {
> +      version = "3.1.0";
> +      src = old.src.override {
> +        rev = "refs/tags/v${version}";
> +        hash = "sha256-ID5OJdARd2N2GYEpcYOpxenpZlhWnWr5fAClAgqEgGg=";
> +      };
> +    }))

```suggestion
    (hiredis.overrideAttrs (new: old: {
      version = "3.1.0";
      src = old.src.override {
        rev = "refs/tags/v${new.version}";
        hash = "sha256-ID5OJdARd2N2GYEpcYOpxenpZlhWnWr5fAClAgqEgGg=";
      };
    }))
```
