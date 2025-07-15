From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/0] python3Packages.pytz: use system tzdata
Date: Tue, 15 Jul 2025 17:41:45 +0000
Message-ID: <425471.rc2208178633@nixpkgs.nixlore.dev>
In-Reply-To: <425471@nixpkgs.nixlore.dev>
References: <425471@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/425471#discussion_r2208178633
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
> @@ -14909,7 +14909,7 @@ self: super: with self; {
>  
>    pytweening = callPackage ../development/python-modules/pytweening { };
>  
> -  pytz = callPackage ../development/python-modules/pytz { };
> +  pytz = callPackage ../development/python-modules/pytz { inherit (pkgs) tzdata; };

```suggestion
  pytz = callPackage ../development/python-modules/pytz {
    inherit (pkgs) tzdata;
  };
```
