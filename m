From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] pgadmin: 8.1 -> 8.2, python3Packages.webauthn 1.11.1 -> 2.0.0, python3Packages.flask-security-too: fix pydantic issue
Date: Mon, 15 Jan 2024 18:21:07 +0000
Message-ID: <280556.rc1452657220@nixpkgs.nixlore.dev>
In-Reply-To: <280556.patch.03649bfdf238@nixpkgs.nixlore.dev>
References: <280556@nixpkgs.nixlore.dev> <280556.patch.03649bfdf238@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/280556#discussion_r1452657220
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/pgadmin4.nix b/nixos/tests/pgadmin4.nix
> @@ -55,6 +55,12 @@ import ./make-test-python.nix ({ pkgs, lib, ... }:
>        machine.wait_until_succeeds("curl -sS localhost:5051/login | grep \"<title>pgAdmin 4</title>\" > /dev/null")
>        # check for missing support files (css, js etc). Should catch not-generated files during build. See e.g. https://github.com/NixOS/nixpkgs/pull/229184
>        machine.succeed("wget -nv --level=1 --spider --recursive localhost:5051/login")
> +      # test idempotenceny
> +      machine.systemctl("stop pgadmin.service")
> +      machine.systemctl("start pgadmin.service")

```suggestion
      machine.systemctl("restart pgadmin.service")
```
