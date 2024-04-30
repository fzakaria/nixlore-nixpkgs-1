From: "yavko" <yavko@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ironbar: 0.14.1 -> 0.15.0; added feature checks
Date: Tue, 30 Apr 2024 03:47:49 +0000
Message-ID: <307726.rc1584093193@nixpkgs.nixlore.dev>
In-Reply-To: <307726.rc1584074875@nixpkgs.nixlore.dev>
References: <307726@nixpkgs.nixlore.dev> <307726.rc1584074875@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/307726#discussion_r1584093193
X-GitHub-Login: yavko
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ir/ironbar/package.nix b/pkgs/by-name/ir/ironbar/package.nix
> @@ -17,20 +17,26 @@
>  , rustPlatform
>  , lib
>  , fetchFromGitHub
> +, luajit
> +, luajitPackages
> +, libpulseaudio
> +, features ? []

You can tell the builder to use a defined set of features like so:
```rs
buildNoDefaultFeatures = true;
buildFeatures = [  ];
```
The way the upstream one does it, is it checks if the provided features list is empty, if it is empty then it will enable default features, otherwise it disables default features and provides the features.
