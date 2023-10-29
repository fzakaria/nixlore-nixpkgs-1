From: "fricklerhandwerk" <fricklerhandwerk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] document differences to built-in fetchers
Date: Sun, 29 Oct 2023 11:19:51 +0000
Message-ID: <263569.rc1375417242@nixpkgs.nixlore.dev>
In-Reply-To: <263569.rc1375235103@nixpkgs.nixlore.dev>
References: <263569@nixpkgs.nixlore.dev> <263569.rc1375235103@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/263569#discussion_r1375417242
X-GitHub-Login: fricklerhandwerk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/builders/fetchers.chapter.md b/doc/builders/fetchers.chapter.md
> @@ -1,12 +1,21 @@
> [...]
> +As opposed to built-in fetchers such as [`builtins.fetchTarball`][https://nixos.org/manual/nix/stable/language/builtins.html#builtins-fetchTarball], which return a store path, Nixpkgs fetchers create [fixed output derivations](https://nixos.org/manual/nix/stable/#fixed-output-drvs).
> +This means that files are downloaded at build time instead of at evaluation time, and are kept in the Nix store.
> +The following table shows an overview of the differences:
> +
> +| Fetchers | Download | Output | Cache |
> +|-|-|-|-|
> +| `builtins.fetch*` | evaluation time | store path | `~/.cache/nix` |
> +| `lib.fetch*` | build time | fixed output derivation | `/nix/store` |

```suggestion
| `pkgs.fetch*` | build time | fixed output derivation | `/nix/store` |
```
