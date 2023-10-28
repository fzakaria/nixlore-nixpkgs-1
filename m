From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] document differences to built-in fetchers
Date: Sat, 28 Oct 2023 13:08:13 +0000
Message-ID: <263569.rc1375252543@nixpkgs.nixlore.dev>
In-Reply-To: <263569.rc1373320334@nixpkgs.nixlore.dev>
References: <263569@nixpkgs.nixlore.dev> <263569.rc1373320334@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/263569#discussion_r1375252543
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/builders/fetchers.chapter.md b/doc/builders/fetchers.chapter.md
> @@ -1,12 +1,21 @@
> [...]
>  
>  Building software with Nix often requires downloading source code and other files from the internet.
> -`nixpkgs` provides *fetchers* for different protocols and services. Fetchers are functions that simplify downloading files.
> +To this end, Nixpkgs provides *fetchers*: functions to obtain remote sources via various protocols and services.
>  
> -## Caveats {#chap-pkgs-fetchers-caveats}
> +As opposed to built-in fetchers such as [`builtins.fetchTarball`][https://nixos.org/manual/nix/stable/language/builtins.html#builtins-fetchTarball], which return a store path, Nixpkgs fetchers create [fixed output derivations](https://nixos.org/manual/nix/stable/#fixed-output-drvs).
> +This means that files are downloaded at build time instead of at evaluation time, and are kept in the Nix store.

Or maybe even two columns:
- `Cache key: ¿all? fetcher arguments / `name` + `hash` arguments`
- `Re-downloaded when: cache key changes, ttl expires, nix cache is nuked, store gc'd / cache key changes, store gc'd`
