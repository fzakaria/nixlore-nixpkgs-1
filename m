From: "KoviRobi" <KoviRobi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] plover.dev: 4.0.0.dev10 -> 4.0.0
Date: Sun, 28 Apr 2024 13:49:33 +0000
Message-ID: <303669.rc1582162305@nixpkgs.nixlore.dev>
In-Reply-To: <303669.rc1581847396@nixpkgs.nixlore.dev>
References: <303669@nixpkgs.nixlore.dev> <303669.rc1581847396@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/303669#discussion_r1582162305
X-GitHub-Login: KoviRobi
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

Ah I see, I don't think you'd need to add a new derivation `plover.rc`, I think `plover.dev` would be fine with a release candidate version -- I think the distinction is full/stable releases vs development releases, and a release candidate I would say is a development release (on its way to being a full release though).

The other way of looking at it is, I don't believe v4.0.0rc2 breaks anything new that v4.0.0dev10 or v4.0.0dev12 doesn't already break.

I.e. both have the following

> Warning: Version 4 is a major change and the configuration file it creates is not compatible with Plover 3 or earlier. Please backup your plover.cfg

and this might be the reason for `plover.stable` vs `plover.dev`, but it's not a reason to have `plover.dev` vs `plover.rc` if this makes sense.

So upgrading to v4.0.0rc2 but keeping it under `plover.dev` should be fine.
