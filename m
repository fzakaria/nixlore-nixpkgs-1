From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python311Packages.pydantic-settings: mark broken
Date: Sun, 12 Nov 2023 18:49:22 +0000
Message-ID: <267088.rc1390462260@nixpkgs.nixlore.dev>
In-Reply-To: <267088.patch.b08f66d69e75@nixpkgs.nixlore.dev>
References: <267088@nixpkgs.nixlore.dev> <267088.patch.b08f66d69e75@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/267088#discussion_r1390462260
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pydantic-settings/default.nix b/pkgs/development/python-modules/pydantic-settings/default.nix
> @@ -46,6 +46,7 @@ buildPythonPackage rec {
>      description = "Settings management using pydantic";
>      homepage = "https://github.com/pydantic/pydantic-settings";
>      license = licenses.mit;
> +    broken = (lib.strings.versionOlder pydantic.version "2.0.0");

```suggestion
    broken = lib.versionOlder pydantic.version "2.0.0";
```
