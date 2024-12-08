From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] python312Packages.{jax,jaxlib}: 0.4.28 -> 0.4.38; use jaxlib-bin by default
Date: Sun, 08 Dec 2024 14:13:53 +0000
Message-ID: <363130.rc1874838904@nixpkgs.nixlore.dev>
In-Reply-To: <363130.patch.214660c708de@nixpkgs.nixlore.dev>
References: <363130@nixpkgs.nixlore.dev> <363130.patch.214660c708de@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/363130#discussion_r1874838904
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/jaxlib/bin.nix b/pkgs/development/python-modules/jaxlib/bin.nix
> @@ -168,10 +174,10 @@ buildPythonPackage {
>  
>    disabled =

```suggestion
  disabled = pythonOlder "3.10";
```
I am not sure that keeping an upper bound makes a ton of sense.
Actually, I would be in favor of removing the `disabled` attribute entirely.
