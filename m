From: "twhitehead" <twhitehead@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ovito: 3.11.1 -> 3.12.2
Date: Wed, 07 May 2025 19:34:10 +0000
Message-ID: <404097.c2860003617@nixpkgs.nixlore.dev>
In-Reply-To: <404097@nixpkgs.nixlore.dev>
References: <404097@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/404097#issuecomment-2860003617
X-GitHub-Login: twhitehead
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

With regard to
```
nixpkgs-review pr 404097 --package ovito
```
it seems to be running
```
.../nix-shell ... --argstr attrs-path .../attrs.nix ... .../review-shell.nix
```
and looking through the code in the `review-shell.nix` file,
```
{
  ...
  attrs-path,
  # Path to Nix file containing a list of attributes to build
  ...
}:

let
  ...
  attrs = lib.flatten (lib.mapAttrsToList extractPackagesForSystem (import attrs-path));
  ...
in
(import nixpkgs-path { }).mkShell {
  ...
  packages = if builtins.length attrs > 50 then [ env ] else attrs;
}

```
it looks like it is supposed to start a shell with the packages in the `attrs.nix` file. However, this file contains nothing
```
{
}
```
which possibly explains why I don't get a `PATH` extended with this built pull request.
