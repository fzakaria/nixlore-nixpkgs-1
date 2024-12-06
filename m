From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] buildNodePackage: enable strictDeps, unbreak some packages on Darwin
Date: Fri, 06 Dec 2024 17:10:38 +0000
Message-ID: <362151.rc1873721923@nixpkgs.nixlore.dev>
In-Reply-To: <362151.patch.e0705250d2b9@nixpkgs.nixlore.dev>
References: <362151@nixpkgs.nixlore.dev> <362151.patch.e0705250d2b9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/362151#discussion_r1873721923
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/node-packages/node-env.nix b/pkgs/development/node-packages/node-env.nix
> @@ -495,10 +495,12 @@ let
>      in
>      stdenv.mkDerivation ({
>        name = "${name}${if version == null then "" else "-${version}"}";

```suggestion
      name = name + lib.optionalString (version != null) "-${version}"
```
