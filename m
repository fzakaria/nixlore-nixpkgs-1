From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] pythonPackages.certbot-dns-inwx: add missing dependency; pythonPackages.inwx-domrobot: init at 3.2.0
Date: Tue, 03 Jun 2025 23:49:53 +0000
Message-ID: <413707.rc2125134624@nixpkgs.nixlore.dev>
In-Reply-To: <413707.patch.021f5eafd815@nixpkgs.nixlore.dev>
References: <413707@nixpkgs.nixlore.dev> <413707.patch.021f5eafd815@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/413707#discussion_r2125134624
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/inwx-domrobot/default.nix b/pkgs/development/python-modules/inwx-domrobot/default.nix
> @@ -0,0 +1,37 @@
> [...]
> +  doCheck = false;
> +
> +  pytestImportsCheck = [ "INWX" ];
> +
> +  meta = {
> +    description = "INWX Domrobot Python Client ";
> +    homepage = "https://github.com/inwx/python-client";
> +    changelog = "https://github.com/inwx/python-client/releases/tag/v${version}";

```suggestion
    changelog = "https://github.com/inwx/python-client/releases/tag/${src.tag}";
```
