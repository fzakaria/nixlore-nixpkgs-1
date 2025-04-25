From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python312Packages.grpc-stubs: init at 1.53.0.5
Date: Fri, 25 Apr 2025 22:27:56 +0000
Message-ID: <401836.rc2060962813@nixpkgs.nixlore.dev>
In-Reply-To: <401836.patch.c912397902c7@nixpkgs.nixlore.dev>
References: <401836@nixpkgs.nixlore.dev> <401836.patch.c912397902c7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/401836#discussion_r2060962813
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/grpc-stubs/default.nix b/pkgs/development/python-modules/grpc-stubs/default.nix
> @@ -0,0 +1,60 @@
> [...]
> +buildPythonPackage rec {
> +  pname = "grpc-stubs";
> +  version = "1.53.0.5";
> +  format = "pyproject";
> +
> +  src = fetchFromGitHub {
> +    owner = "shabbyrobe";
> +    repo = "${pname}";

We want to avoid linking repo name with pname:
- #277994
```suggestion
    repo = "grpc-stubs";
```
