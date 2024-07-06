From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/65] freebsd: various new packages to support a NixBSD system
Date: Sat, 06 Jul 2024 16:13:54 +0000
Message-ID: <320475.c2211809409@nixpkgs.nixlore.dev>
In-Reply-To: <320475@nixpkgs.nixlore.dev>
References: <320475@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/320475#issuecomment-2211809409
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`freebsd.drm-kmod.patches` fails to evaluate with non-existent path:

```
$ nix-instantiate -A freebsd.drm-kmod.patches --argstr system x86_64-linux
error:
       … while calling the 'concatMap' builtin
         at pkgs/os-specific/bsd/freebsd/lib/default.nix:82:5:
           81|     in
           82|     lib.lists.concatMap splitPatch consolidated;
             |     ^
           83| }

       … while calling the 'map' builtin
         at pkgs/os-specific/bsd/freebsd/lib/default.nix:78:28:
           77|           derive = patchLines: writeText "freebsd-patch" (lib.concatLines patchLines);
           78|           derivedPatches = builtins.map derive filteredLines;
             |                            ^
           79|         in

       (stack trace truncated; use '--show-trace' to show the full, detailed trace)

       error: attribute 'path' missing
       at pkgs/os-specific/bsd/freebsd/pkgs/mkDerivation.nix:110:75:
          109|         (lib.optionals (attrs.autoPickPatches or true) (
          110|           freebsd-lib.filterPatches patches (attrs.extraPaths or [ ] ++ [ attrs.path ])
             |                                                                           ^
          111|         ))
```

Note it's a "syntax" error to try to dereference invalid attribute. Is it possible to have a check to return an exception here? (Inless it's a genuine bug)
