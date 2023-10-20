From: "Profpatsch" <Profpatsch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] haskell-language-server: allow specifying a set of formatters that should be included
Date: Fri, 20 Oct 2023 10:50:59 +0000
Message-ID: <261848.rc1366817166@nixpkgs.nixlore.dev>
In-Reply-To: <261848.rc1366229327@nixpkgs.nixlore.dev>
References: <261848@nixpkgs.nixlore.dev> <261848.rc1366229327@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/261848#discussion_r1366817166
X-GitHub-Login: Profpatsch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/haskell/haskell-language-server/withWrapper.nix b/pkgs/development/tools/haskell/haskell-language-server/withWrapper.nix
> @@ -13,9 +78,44 @@
> [...]
> +        lib.attrsToList
> +      ];
> +      # all flags to disable
> +      flags = map (fmt: fmt.value.cabalFlag) unwanted;
> +      # all dependencies to remove from hls
> +      deps = lib.concatMap (fmt: fmt.value.packages) unwanted;
> +
> +      # null out elements where the predicate is false

I removed the function and switched to `lib.filter`.
