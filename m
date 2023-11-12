From: "DavHau" <DavHau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/0] fetchPypiLegacy: init PyPi legacy API fetcher
Date: Sun, 12 Nov 2023 12:44:24 +0000
Message-ID: <266853.rc1390401439@nixpkgs.nixlore.dev>
In-Reply-To: <266853.r1726241456@nixpkgs.nixlore.dev>
References: <266853@nixpkgs.nixlore.dev> <266853.r1726241456@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/266853#discussion_r1390401439
X-GitHub-Login: DavHau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/fetchpypilegacy/default.nix b/pkgs/build-support/fetchpypilegacy/default.nix
> @@ -0,0 +1,44 @@
> [...]
> +let
> +  urls' = urls ++ lib.optional (url != null) url;
> +
> +  pathParts = lib.filter ({ prefix, path }: "NETRC" == prefix) builtins.nixPath;
> +  netrc_file =
> +    if (pathParts != [ ])
> +    then (lib.head pathParts).path
> +    else "";

Maybe this deserves a comment or mention in the docs? I couldn't find this elsewhere in nixpkgs and assume it's not a commonly well understood pattern
