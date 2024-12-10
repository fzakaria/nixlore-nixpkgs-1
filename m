From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] inkscape: 1.3.2 -> 1.4
Date: Tue, 10 Dec 2024 22:26:28 +0000
Message-ID: <348253.rc1879000753@nixpkgs.nixlore.dev>
In-Reply-To: <348253.patch.5a072ae0ed1f@nixpkgs.nixlore.dev>
References: <348253@nixpkgs.nixlore.dev> <348253.patch.5a072ae0ed1f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/348253#discussion_r1879000753
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/graphics/inkscape/default.nix b/pkgs/applications/graphics/inkscape/default.nix
> @@ -182,14 +168,34 @@ stdenv.mkDerivation rec {
>      done
>    '';
>  
> -  passthru.tests.ps2pdf-plugin = callPackage ./test-ps2pdf-plugin.nix { };
> +  passthru = {
> +    tests = {
> +      ps2pdf-plugin = callPackage ./test-ps2pdf-plugin.nix { };
> +      inkex = python3Packages.inkex;

We already have `python3` in scope so it will be cleaner to do

```suggestion
      inherit (python3.pkgs) inkex;
```

The difference from `python3Packages` does not matter in this context.
