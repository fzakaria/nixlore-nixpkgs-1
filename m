From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python313Packages.standard-mailcap: init at 3.13.0
Date: Sun, 15 Dec 2024 22:07:20 +0000
Message-ID: <365443.rc1885899987@nixpkgs.nixlore.dev>
In-Reply-To: <365443.patch.d5e921608751@nixpkgs.nixlore.dev>
References: <365443@nixpkgs.nixlore.dev> <365443.patch.d5e921608751@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/365443#discussion_r1885899987
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
> @@ -15335,6 +15335,8 @@ self: super: with self; {
>  
>    stamina = callPackage ../development/python-modules/stamina { };
>  
> +  standard-mailcap = callPackage ../development/python-modules/standard-mailcap { };

```suggestion
  standard-mailcap = if pythonOlder "3.13" then null else callPackage ../development/python-modules/standard-mailcap { };
```
