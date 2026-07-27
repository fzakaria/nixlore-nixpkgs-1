From: "luochen1990" <luochen1990@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/postgresql: add ensureDatabases.*.withOptions
Date: Mon, 27 Jul 2026 05:17:49 +0000
Message-ID: <339195.rc3654568897@nixpkgs.nixlore.dev>
In-Reply-To: <339195.rc3651242777@nixpkgs.nixlore.dev>
References: <339195@nixpkgs.nixlore.dev> <339195.rc3651242777@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/339195#discussion_r3654568897
X-GitHub-Login: luochen1990
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/databases/postgresql.nix b/nixos/modules/services/databases/postgresql.nix
> @@ -575,9 +613,22 @@ in
> [...]
> +                pg-str = s: "'${builtins.replaceStrings ["'"] ["''"] s}'";
> +                name = database.name;
> +                options = lib.mapAttrsToList (k: v: "${k} = ${
> +                  if elem (toLower k) ["owner" "template" "tablespace"] then (pg-ident v)
> +                  else if elem (toLower k) ["connection limit" "oid"] then "${v}" # int
> +                  else (pg-str v) # for ["encoding" "strategy" "locale" "lc_collate" "lc_ctype" "icu_locale" "icu_rules" "locale_provider" "collation_version"]
> +                }") database.withOptions;
> +                optionsStr = if builtins.length options > 0 then "WITH " + lib.concatStringsSep " " options else "";

Thanks for the review, but this PR is currently blocked by more serious design preference issues. Although I don't believe that "declaring something runs only during initialization" violates the declarative paradigm, it seems I am unable to convince the maintainers who hold this view, and I am powerless in this regard. Therefore, continuing to improve this PR is futile before this issue is substantively resolved. If you can help advance the resolution of this issue, I would be extremely grateful.
