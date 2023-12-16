From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] callFunction: init
Date: Sat, 16 Dec 2023 13:41:36 +0000
Message-ID: <274179.rc1428813166@nixpkgs.nixlore.dev>
In-Reply-To: <274179.patch.f86c34ce148a@nixpkgs.nixlore.dev>
References: <274179@nixpkgs.nixlore.dev> <274179.patch.f86c34ce148a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/274179#discussion_r1428813166
X-GitHub-Login: Ma27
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

The vast majority here seems to be a duplicate to `callFunctionWith`. Since the logic is highly related (calling a function with a set of automatically detected args), wouldn't it make sense to merge the two together?
