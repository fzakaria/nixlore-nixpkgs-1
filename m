From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.sourmash: 4.8.4 -> 4.8.11
Date: Thu, 01 Aug 2024 09:33:03 +0000
Message-ID: <298393.rc1699841102@nixpkgs.nixlore.dev>
In-Reply-To: <298393.patch.4c946aea09f0@nixpkgs.nixlore.dev>
References: <298393@nixpkgs.nixlore.dev> <298393.patch.4c946aea09f0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/298393#discussion_r1699841102
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/sourmash/default.nix b/pkgs/development/python-modules/sourmash/default.nix
> @@ -19,26 +21,34 @@
> [...]
> -  version = "4.8.4";
> -  format = "pyproject";
> -  disabled = pythonOlder "3.8";
> +  version = "4.8.11";
> +  pyproject = true;
> +  disabled = pythonOlder "3.9";
> +
> +  stdenv = stdenv';

```suggestion
  stdenv = if stdenv.isDarwin then overrideSDK stdenv { darwinMinVersion = "10.14"; } else stdenv;
```
