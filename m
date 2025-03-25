From: "rvl" <rvl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] saxon: add query and transform binaries; clean-up
Date: Tue, 25 Mar 2025 03:03:26 +0000
Message-ID: <386860.rc2011214865@nixpkgs.nixlore.dev>
In-Reply-To: <386860.patch.4d657c9c560a@nixpkgs.nixlore.dev>
References: <386860@nixpkgs.nixlore.dev> <386860.patch.4d657c9c560a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/386860#discussion_r2011214865
X-GitHub-Login: rvl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/java/saxon/default.nix b/pkgs/development/libraries/java/saxon/default.nix
> @@ -36,21 +37,35 @@ let
> [...]
> -          chmod a+x $out/bin/${mainProgram}
> -        '';
> +        nativeBuildInputs = [
> +          unzip
> +          makeWrapper
> +        ];
> +
> +        unpackCmd = "unzip $src -d src";

The same effect could also be achieved with this:
```suggestion
        sourceRoot = ".";
```
Up to you to choose whichever you prefer.
