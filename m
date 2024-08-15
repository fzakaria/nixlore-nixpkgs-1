From: "Twey" <Twey@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] plover.dev: 4.0.0.dev10 -> 4.0.0
Date: Thu, 15 Aug 2024 12:34:09 +0000
Message-ID: <303669.rc1718340441@nixpkgs.nixlore.dev>
In-Reply-To: <303669.rc1581847396@nixpkgs.nixlore.dev>
References: <303669@nixpkgs.nixlore.dev> <303669.rc1581847396@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/303669#discussion_r1718340441
X-GitHub-Login: Twey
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

I agree with this, I'm perfectly happy for `plover.dev` to be an RC.  I only added the `stable`/`dev` split because `stable` didn't have any updates for a very long time.  If we consider `plover.stable` to be deprecated and we don't expect many people to be using it (the last stable release of Plover is from 2017!) then I wouldn't even mind doing away with this distinction and having the main `plover` attribute refer to 4.0.0-rc.2.
