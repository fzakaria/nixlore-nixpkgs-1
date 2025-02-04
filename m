From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] sweethome3d: add darwin support
Date: Tue, 04 Feb 2025 12:56:51 +0000
Message-ID: <375760.rc1941116124@nixpkgs.nixlore.dev>
In-Reply-To: <375760.patch.2104422985fa@nixpkgs.nixlore.dev>
References: <375760@nixpkgs.nixlore.dev> <375760.patch.2104422985fa@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/375760#discussion_r1941116124
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/sweethome3d/default.nix b/pkgs/applications/misc/sweethome3d/default.nix
> @@ -1,132 +1,55 @@
> [...]
> +    mainProgram = lib.toLower module;
>    };
> -
> +in
> +{
> +  application =
> +    if stdenv.hostPlatform.isDarwin then
> +      callPackage ./darwin {

```suggestion
      callPackage ./darwin.nix {
```
