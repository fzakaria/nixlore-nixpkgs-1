From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] postgresql.withPackages.pg_config: fix paths
Date: Fri, 27 Jun 2025 14:55:45 +0000
Message-ID: <419486.rc2172225191@nixpkgs.nixlore.dev>
In-Reply-To: <419486.rc2172210653@nixpkgs.nixlore.dev>
References: <419486@nixpkgs.nixlore.dev> <419486.rc2172210653@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/419486#discussion_r2172225191
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/sql/postgresql/generic.nix b/pkgs/servers/sql/postgresql/generic.nix
> @@ -610,66 +610,78 @@ let
> [...]
> -            postgresql
> +        pathsToLink = [
> +          "/"
> +          "/bin"
> +          "/share/postgresql/extension"
> +          # Unbreaks Omnigres' build system
> +          "/share/postgresql/timezonesets"
> +          "/share/postgresql/tsearch_data"

I understood https://github.com/NixOS/nixpkgs/pull/407920#pullrequestreview-2910106620, namely the following, as you being OK with that part:

> I guess I'll rebuild the extensions with it now and see if I catch something obvious. But if that's not the case, I'd say that we should ship it: I'm very much in favor of getting rid fo the pathsToLink-hack asap, but I do agree that this is a valid correctness fix.

The remaining discussion in the other PR afterwards was about a different issue, where I temporarily *re-introduced the cmake flags*, which were intended to be removed in the first place. This was because of a buggy implementation I had temporarily, which I have fixed now. The correctness issue is resolved very well, the only inconsistency is `pathToLink` which remains - hopefully only temporarily, so. But even if it sticks longer, then the correctness thing is important, so that we're not getting other extensions/packages locked in on the bad behavior as well.
