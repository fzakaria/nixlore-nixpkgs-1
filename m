From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/15] xen: code quality updates and generic patch deduplication
Date: Wed, 21 Aug 2024 00:48:15 +0000
Message-ID: <333948.rc1724142075@nixpkgs.nixlore.dev>
In-Reply-To: <333948.patch.70ff32c47bea@nixpkgs.nixlore.dev>
References: <333948@nixpkgs.nixlore.dev> <333948.patch.70ff32c47bea@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/333948#discussion_r1724142075
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/virtualization/xen/generic/default.nix b/pkgs/applications/virtualization/xen/generic/default.nix
> @@ -128,32 +135,93 @@ let
> [...]
> -  withPrefetchedSources =
> -    sourcePkg: lib.strings.concatLines (lib.attrsets.mapAttrsToList sourcePkg prefetchedSources);
> +
> +  # Gets a list containing the names of the top-level attribute for each pre-fetched
> +  # source, to be used in the map functions below.
> +  prefetchedSourcesList = lib.attrsets.mapAttrsToList (name: value: name) prefetchedSources;
> +
> +  # Produces a string concatnated with newlines with `patch` commands to be ran on postPatch.

Non‐blocking nit: “concatenated” (and “concatnating” just below).
