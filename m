From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] fontconfig: 2.16.0 -> 2.16.2
Date: Wed, 23 Apr 2025 07:35:47 +0000
Message-ID: <401037.rc2055437179@nixpkgs.nixlore.dev>
In-Reply-To: <401037.patch.f80a788128b2@nixpkgs.nixlore.dev>
References: <401037@nixpkgs.nixlore.dev> <401037.patch.f80a788128b2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/401037#discussion_r2055437179
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/fontconfig/default.nix b/pkgs/development/libraries/fontconfig/default.nix
> @@ -86,15 +89,23 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
> +  passthru = {
> +    tests = {
> +      pkg-config = testers.hasPkgConfigModules {
> +        package = finalAttrs.finalPackage;
> +      };
>      };
> +
> +    updateScript = nix-update-script { };

`nix-update` heuristics might not handle the dist tarball but the following should work:

```suggestion
    updateScript = gitUpdater {
      url = "https://gitlab.freedesktop.org/fontconfig/fontconfig.git";
    };
```
