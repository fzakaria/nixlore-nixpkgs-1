From: "getchoo" <getchoo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python312Packages.django-q2: init at 1.7.4; mailmanPackages.hyperkitty: 1.3.9 -> 1.3.12; mailmanPackages: use python 3.12; python3Packages.django-q: drop
Date: Tue, 10 Dec 2024 04:24:14 +0000
Message-ID: <363754.rc1877281457@nixpkgs.nixlore.dev>
In-Reply-To: <363754.patch.1b8f54d2a16c@nixpkgs.nixlore.dev>
References: <363754@nixpkgs.nixlore.dev> <363754.patch.1b8f54d2a16c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/363754#discussion_r1877281457
X-GitHub-Login: getchoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/mail/mailman/python.nix b/pkgs/servers/mail/mailman/python.nix
> @@ -20,13 +20,14 @@ lib.fix (self: python3.override {
> [...]
> +      hiredis = super.hiredis.overrideAttrs ({ src, ... }: let
> +        version = "3.1.0";
> +      in {
> +        inherit version;
> +        src = src.override {
> +          rev = "refs/tags/v${version}";
> +          hash = "sha256-ID5OJdARd2N2GYEpcYOpxenpZlhWnWr5fAClAgqEgGg=";
>          };

```suggestion
      hiredis = super.hiredis.overrideAttrs (new: { src, ... }: {
        version = "3.1.0";
        src = src.override {
          rev = "refs/tags/v${new.version}";
          hash = "sha256-ID5OJdARd2N2GYEpcYOpxenpZlhWnWr5fAClAgqEgGg=";
        };
```
