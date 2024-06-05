From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/systemd: allow running shellcheck on generated systemd scripts
Date: Wed, 05 Jun 2024 10:44:34 +0000
Message-ID: <311394.rc1627489448@nixpkgs.nixlore.dev>
In-Reply-To: <311394.r2098742235@nixpkgs.nixlore.dev>
References: <311394@nixpkgs.nixlore.dev> <311394.r2098742235@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/311394#discussion_r1627489448
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/activation/activation-script.nix b/nixos/modules/system/activation/activation-script.nix
> @@ -168,7 +168,7 @@ in
>  
>        apply = set: {
>          script = ''
> -          unset PATH
> +          export PATH=/empty

We would add /empty to the beginning of the path here which I don't think we want to do.

```suggestion
          export PATH=
```
