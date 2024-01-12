From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] poetry: fix up dependencies
Date: Fri, 12 Jan 2024 15:43:25 +0000
Message-ID: <280522.rc1450622107@nixpkgs.nixlore.dev>
In-Reply-To: <280522.rc1450583197@nixpkgs.nixlore.dev>
References: <280522@nixpkgs.nixlore.dev> <280522.rc1450583197@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/280522#discussion_r1450622107
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/package-management/poetry/unwrapped.nix b/pkgs/tools/package-management/poetry/unwrapped.nix
> @@ -59,8 +59,8 @@ buildPythonPackage rec {
>    ];
>  
>    pythonRelaxDeps = [
> -    # only pinned to avoid dependency on Rust
> -    "jsonschema"
> +    # platformdirs 4.x is backwards compatible; https://github.com/python-poetry/poetry/commit/eb80d10846f7336b0b2a66ce2964e72dffee9a1c

> To clarify, you want me to fetch a patch, so that it fails to apply on the next bump, so we remember to remove it again?

We don't update poetry in the batch upgrades, so we won't forget to remove the patch.
Anyway, if you prefer `pythonRelaxDeps` that's fine with me though I can't guarantee I won't forget to remove it.
