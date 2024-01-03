From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] callFunction: init
Date: Wed, 03 Jan 2024 23:18:39 +0000
Message-ID: <274179.rc1441081590@nixpkgs.nixlore.dev>
In-Reply-To: <274179.rc1428813166@nixpkgs.nixlore.dev>
References: <274179@nixpkgs.nixlore.dev> <274179.rc1428813166@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/274179#discussion_r1441081590
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/customisation.nix b/lib/customisation.nix
> @@ -120,6 +151,64 @@ rec {
> [...]
> +      errorForArg = errorForFnArgs fn (autoArgs // args) fargs;
> +
> +      # Only show the error for the first missing argument
> +      error = errorForArg (head (attrNames missingArgs));
> +
> +    in if missingArgs == {}
> +       then f allArgs
> +       else throw "lib.customisation.callFunctionWith: ${error}";

I'll try to refactor it... should be do-able
