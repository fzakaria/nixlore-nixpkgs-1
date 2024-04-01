From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/castopod: updated nixos test and module
Date: Mon, 01 Apr 2024 16:09:37 +0000
Message-ID: <292835.rc1546517378@nixpkgs.nixlore.dev>
In-Reply-To: <292835.patch.301a66e8ea54@nixpkgs.nixlore.dev>
References: <292835@nixpkgs.nixlore.dev> <292835.patch.301a66e8ea54@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/292835#discussion_r1546517378
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/castopod.nix b/nixos/tests/castopod.nix
> @@ -4,84 +4,230 @@ import ./make-test-python.nix ({ pkgs, lib, ... }:
> [...]
> +          (name: _: "127.0.0.1 ${name}")
> +          nodes.castopod.services.nginx.virtualHosts);
> +
>      services.castopod = {
>        enable = true;
>        database.createLocally = true;
>        localDomain = "castopod.example.com";
> +      maxUploadSize = 512;

```suggestion
      maxUploadSize = "512M";
```
