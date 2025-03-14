From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/26] python3Packages.posting: init at 2.5.4
Date: Fri, 14 Mar 2025 21:44:28 +0000
Message-ID: <381460.rc1996323907@nixpkgs.nixlore.dev>
In-Reply-To: <381460.patch.138cb1988e0e@nixpkgs.nixlore.dev>
References: <381460@nixpkgs.nixlore.dev> <381460.patch.138cb1988e0e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/381460#discussion_r1996323907
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/posting/default.nix b/pkgs/development/python-modules/posting/default.nix
> @@ -0,0 +1,87 @@
> [...]
> +
> +    format = "pyproject";
> +    nativeBuildInputs = with python3Packages; [
> +      hatchling
> +    ];
> +  };
> +
> +in python3Packages.buildPythonPackage rec {

```suggestion
in buildPythonPackage rec {
```
Do not use python3Packages in python-modules (the package must be generic to different Python versions, python3Packages is a fixed version)
