From: "rvl" <rvl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] haskellPackages.gi-gtk_4: Build fixes
Date: Sun, 11 Feb 2024 00:36:23 +0000
Message-ID: <287483.c1937371863@nixpkgs.nixlore.dev>
In-Reply-To: <287483@nixpkgs.nixlore.dev>
References: <287483@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/287483#issuecomment-1937371863
X-GitHub-Login: rvl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The gi-gtk_4 alias is unconventional but I think it makes sense.

With the alias I'm trying to provide a stable name for users of `gi-gtk >=4`.

However, this solution isn't fully satisfactory to me, because:
 - user overlays may override the alias attribute `gi-gtk_4` instead of the real attribute `gi-gtk_4_0_8`, leading to unexpected results.
 - in `configuration-*.nix`, build fix overrides are applied to the real attribute `gi-gtk_4_0_8`, not the alias `gi-gtk_4`. If there is a new hackage version released, e.g. `gi-gtk_4_0_9`, all references anyway to `gi-gtk_4_0_8` need to be changed, otherwise there are eval errors.

Perhaps the `configuration-*.nix` overlays could _rename_ instead of alias? i.e. remove the `gi-gtk_4_0_8` attribute leaving only `gi-gtk_4`. It would help with the above 2 problems, though would be _even more_ unconventional.
 
> I am confused about the pkgconfig workaround. Didn’t we enable that workaround by default? Are the overrides actually needed? \cc @sternenseemann

I was a bit unclear about which workaround...

There is the `__propagatePkgConfigDepends` workaround which is applied globally for all affected ghc versions. This thing works, but introduces an excessively large list of `allPkgconfigDepends`. For some packages, the list of pkg-config packages is so large that the gcc command line becomes too long ⇒ build failure!

Enter the second workaround, `__onlyPropagateKnownPkgConfigModules` (disabled by default), which limits dependency propagation to packages which have a `meta.pkgConfigModules` attribute. This works a little better, but relies on library packages having `meta.pkgConfigModules`, otherwise Cabal will report "missing" pkg-config dependencies. (NB. Those "missing" dependencies aren't actually necessary for a non-static build, but Cabal doesn't know that).
