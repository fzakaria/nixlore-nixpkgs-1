From: "snaakey" <snaakey@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/conduwuit: init
Date: Wed, 20 Nov 2024 16:30:58 +0000
Message-ID: <353651.rc1850635799@nixpkgs.nixlore.dev>
In-Reply-To: <353651.patch.5161dce85569@nixpkgs.nixlore.dev>
References: <353651@nixpkgs.nixlore.dev> <353651.patch.5161dce85569@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/353651#discussion_r1850635799
X-GitHub-Login: snaakey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/matrix/conduwuit.nix b/nixos/modules/services/matrix/conduwuit.nix
> @@ -0,0 +1,245 @@
> [...]
> +    package = lib.mkPackageOption pkgs "conduwuit" { };
> +
> +    settings = lib.mkOption {
> +      type = lib.types.submodule {
> +        freeformType = format.type;
> +        options = {
> +          global.server_name = lib.mkOption {
> +            type = lib.types.str;

```suggestion
            type = lib.types.nonEmptyStr;
            default = "";
```
Give users a type error instead of the generic `option was accessed but has no value` error if undefined.
