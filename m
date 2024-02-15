From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/tinyproxy: fix the quotes around the filter path
Date: Thu, 15 Feb 2024 12:32:05 +0000
Message-ID: <289025.rc1490940615@nixpkgs.nixlore.dev>
In-Reply-To: <289025.patch.149fb601dd15@nixpkgs.nixlore.dev>
References: <289025@nixpkgs.nixlore.dev> <289025.patch.149fb601dd15@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/289025#discussion_r1490940615
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/tinyproxy.nix b/nixos/modules/services/networking/tinyproxy.nix
> @@ -4,9 +4,11 @@ with lib;
>  
>  let
>    cfg = config.services.tinyproxy;
> +  containsPath = value: if builtins.isString value then lib.hasPrefix "/" value else false;
>    mkValueStringTinyproxy = with lib; v:
>          if true  ==         v then "yes"
>          else if false ==    v then "no"
> +        else if containsPath v then ''"${v}"''

```suggestion
        else if types.path.check v then ''"${v}"''
```
