From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312Packages.autopep8: add support for python 3.12
Date: Sun, 03 Mar 2024 05:23:02 +0000
Message-ID: <292563.rc1510169387@nixpkgs.nixlore.dev>
In-Reply-To: <292563.patch.43724ca07635@nixpkgs.nixlore.dev>
References: <292563@nixpkgs.nixlore.dev> <292563.patch.43724ca07635@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/292563#discussion_r1510169387
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/autopep8/default.nix b/pkgs/development/python-modules/autopep8/default.nix
> @@ -22,6 +24,19 @@ buildPythonPackage rec {
>      hash = "sha256-TuaDnZqn9mRUsoDJkj9JK4ztvzl9JTwAk8nghIkZBvw=";
>    };
>  
> +  patches = [
> +    # patch to support python 3.12. To remove after updating autopep8 to version > 2.0.4
> +    (fetchpatch {
> +      name = "fix-python-3.12.patch";
> +      url = "https://github.com/hhatto/autopep8/compare/8f12c0a..af7399d.diff";

How about updating `src` and `version` to `2.0.4-unstable-2023-10-27`?
