From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] dotbot: init at 1.20.1
Date: Fri, 03 Nov 2023 04:17:46 +0000
Message-ID: <264729.rc1381145291@nixpkgs.nixlore.dev>
In-Reply-To: <264729.patch.09499a0580db@nixpkgs.nixlore.dev>
References: <264729@nixpkgs.nixlore.dev> <264729.patch.09499a0580db@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/264729#discussion_r1381145291
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/do/dotbot/package.nix b/pkgs/by-name/do/dotbot/package.nix
> @@ -0,0 +1,45 @@
> +{ lib
> +, python3Packages
> +, fetchFromGitHub
> +}:
> +
> +with python3Packages;

Using `with` statements at the top level is not preferred.
This is because it makes it difficult to tell which variables come from python3Packages.
If necessary, it is better to restrict the scope as follows.

```nix
nativeBuildInputs = with python3Packages; [
  setuptools
];
```
