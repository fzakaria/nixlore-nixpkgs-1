From: "FirelightFlagboy" <FirelightFlagboy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] plover.dev: 4.0.0.dev10 -> 4.0.0
Date: Sun, 28 Apr 2024 08:28:59 +0000
Message-ID: <303669.rc1582057894@nixpkgs.nixlore.dev>
In-Reply-To: <303669.rc1581847396@nixpkgs.nixlore.dev>
References: <303669@nixpkgs.nixlore.dev> <303669.rc1581847396@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/303669#discussion_r1582057894
X-GitHub-Login: FirelightFlagboy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/plover/default.nix b/pkgs/applications/misc/plover/default.nix
> @@ -1,13 +1,72 @@
> [...]
> +      pythonImportsCheck = [
> +        "rtf_tokenize"
> +      ];
> +    };
> +  in mkDerivationWith buildPythonPackage rec {
>      pname = "plover";
> -    version = "4.0.0.dev10";
> +    version = "4.0.0.dev12";

The current pattern for `plover` on `nixpkgs` is `plover.stable` (deprecated) and `plover.dev`. 

Since it's my first contribution to `nixpkgs` I wanted to start with something simple and providing the `v4.0.0-rc.2` would have required to add a new derivation for `plover.rc` (by following the previous pattern) (but I may provide a PR for that version in the future).

Instead I've choose to provide an update for `plover.dev` even tho it's an old version (2022) to take a hands-on the PR process of `nixpkgs`.
