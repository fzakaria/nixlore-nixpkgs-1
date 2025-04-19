From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] zed-editor: 0.176.2 -> 0.176.3
Date: Sat, 19 Apr 2025 18:53:52 +0000
Message-ID: <387808.c2816824951@nixpkgs.nixlore.dev>
In-Reply-To: <387808@nixpkgs.nixlore.dev>
References: <387808@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/387808#issuecomment-2816824951
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Bisect says 97891783561c8245d2a75c96aa09cd7479846032 `zed-editor: use finalAttrs.finalPackage whenever possible` broke `zed-editor.tests` eval in `master` as:

```
    $ nix-instantiate -A zed-editor.tests
    error:
       … while evaluating the attribute 'withGles'
         at pkgs/by-name/ze/zed-editor/package.nix:322:9:
          321|       // lib.optionalAttrs stdenv.hostPlatform.isLinux {
          322|         withGles = finalAttrs.finalPackage.override { withGLES = true; };
             |         ^
          323|       };

       … while evaluating the attribute 'finalPackage.override'
         at pkgs/stdenv/generic/make-derivation.nix:87:40:
           86|       # An infinite recursion here can be caused by having the attribute names of expression `e` in `.overrideAttrs(finalAttrs: previousAttrs: e)` depend on `finalAttrs`. Only the attribute values of `e` can depend on `finalAttrs`.
           87|       args = rattrs (args // { inherit finalPackage overrideAttrs; });
             |                                        ^
           88|       #              ^^^^

       error: attribute 'override' missing
       at pkgs/by-name/ze/zed-editor/package.nix:322:20:
          321|       // lib.optionalAttrs stdenv.hostPlatform.isLinux {
          322|         withGles = finalAttrs.finalPackage.override { withGLES = true; };
             |                    ^
          323|       };
```
