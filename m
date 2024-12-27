From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312Packages.pgpy: fix build
Date: Fri, 27 Dec 2024 09:09:36 +0000
Message-ID: <368110.rc1898379999@nixpkgs.nixlore.dev>
In-Reply-To: <368110@nixpkgs.nixlore.dev>
References: <368110@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/368110#discussion_r1898379999
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
> @@ -15427,6 +15427,8 @@ self: super: with self; {
>  
>    stamina = callPackage ../development/python-modules/stamina { };
>  
> +  standard-imghdr = callPackage ../development/python-modules/standard-imghdr { };

```suggestion
  standard-imghdr = if pythonOlder "3.13" then null else callPackage ../development/python-modules/standard-imghdr { };
```
