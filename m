From: "pennae" <pennae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] document differences to built-in fetchers
Date: Thu, 26 Oct 2023 14:58:33 +0000
Message-ID: <263569.rc1373320334@nixpkgs.nixlore.dev>
In-Reply-To: <263569.patch.171e5b2568d9@nixpkgs.nixlore.dev>
References: <263569@nixpkgs.nixlore.dev> <263569.patch.171e5b2568d9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/263569#discussion_r1373320334
X-GitHub-Login: pennae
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

they're kept in the store in both cases, so this may be a bit misleading. perhaps it's better to reference nix's `tarball-ttl` here, since nix fetcher will invalidate their fetch results after this ttl and require network activity to verify they're still good, while FOD fetches remain valid forever. might also be a good column for the table, `Invalidated by: ttl, remote server / hash change` perhaps?
