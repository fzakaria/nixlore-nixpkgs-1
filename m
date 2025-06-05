From: "dtomvan" <dtomvan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] tree-sitter-grammars: refactor grammar sources
Date: Thu, 05 Jun 2025 23:03:05 +0000
Message-ID: <408414.rc2130819488@nixpkgs.nixlore.dev>
In-Reply-To: <408414.patch.9bfc2e203bf0@nixpkgs.nixlore.dev>
References: <408414@nixpkgs.nixlore.dev> <408414.patch.9bfc2e203bf0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/408414#discussion_r2130819488
X-GitHub-Login: dtomvan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/parsing/tree-sitter/grammars/default.nix b/pkgs/development/tools/parsing/tree-sitter/grammars/default.nix
> @@ -1,124 +1,92 @@
> [...]
> +      ref = lib.elemAt parts 5;
> +    in
> +    {
> +      type = lib.elemAt parts 0;
> +      owner = lib.elemAt parts 1;
> +      repo = lib.elemAt parts 2;
> +    }
> +    // lib.optionalAttrs (ref != null) { inherit ref; };

Just for arguments' sake: Do we really *need* this to be done through flakerefs, or is the (arguably more verbose but more widely used through nixpkgs) `fetchFrom*` family of fetchers fine here? Flakerefs are definitely more terse here though. I just don't know whether we should have something like this _just_ for tree-sitter grammars.
